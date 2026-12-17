/// محلّل إشعارات التحويلات المالية — Dart نقي قابل للاختبار.
///
/// بيشتغل على الجهاز فقط: بيستخرج الحقول المالية من نص الإشعار
/// وبيرجعها، والنص الخام نفسه لا يتحفظ ولا يترفع للسيرفر.
/// القاعدة: لو الإشعار مش واضح (OTP، رصيد بس، اتجاه ملتبس،
/// مبلغ غير مؤكد) بيرجع null بدل التخمين — غلطة فلوس أخطر من
/// عملية ما اتسجلتش.
library;

/// عملية مستخرجة جاهزة للإرسال للباك إند (POST /api/imported-payments).
class ParsedImportedPayment {
  final String provider; // VodafoneCash / InstaPay / Bank
  final double amount;
  final String direction; // Incoming / Outgoing
  final String? senderName;
  final String? senderPhone;
  final String? externalReference;
  final DateTime occurredAt;
  final double confidence; // 0..1

  const ParsedImportedPayment({
    required this.provider,
    required this.amount,
    required this.direction,
    this.senderName,
    this.senderPhone,
    this.externalReference,
    required this.occurredAt,
    required this.confidence,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
    'provider': provider,
    'amount': amount,
    'direction': direction,
    'senderName': senderName,
    'senderPhone': senderPhone,
    'externalReference': externalReference,
    'occurredAt': occurredAt.toUtc().toIso8601String(),
    'confidence': confidence,
  };

  factory ParsedImportedPayment.fromJson(Map<String, dynamic> json) {
    return ParsedImportedPayment(
      provider: json['provider'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      direction: json['direction'] as String? ?? '',
      senderName: json['senderName'] as String?,
      senderPhone: json['senderPhone'] as String?,
      externalReference: json['externalReference'] as String?,
      occurredAt:
          DateTime.tryParse(json['occurredAt'] as String? ?? '') ??
          DateTime.now(),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
    );
  }
}

class PaymentNotificationParser {
  const PaymentNotificationParser();

  /// حد الثقة الأدنى لقبول عملية. تحت كده بنرفض بدل ما نخمّن.
  static const double minConfidence = 0.65;

  /// علامات OTP — أي إشعار فيه واحدة من دول بيترفض فوراً.
  static const List<String> _otpMarkers = <String>[
    'otp',
    'one-time',
    'one time password',
    'verification code',
    'رمز التحقق',
    'كود التحقق',
    'رمز التأكيد',
    'كود التأكيد',
    'لا تشارك',
    'do not share',
    "don't share",
  ];

  static const List<String> _incomingMarkers = <String>[
    'استلمت',
    'تم استلام',
    'تم الاستلام',
    'وصلك',
    'تم إضافة',
    'أضيف إلى',
    'اضيف الى',
    'تحويل وارد',
    'إيداع',
    'ايداع',
    'received',
    'credited',
    'incoming transfer',
    'deposit',
  ];

  static const List<String> _outgoingMarkers = <String>[
    'تم تحويل',
    'قمت بتحويل',
    'أرسلت',
    'ارسلت',
    'تم خصم',
    'خصم مبلغ',
    'تحويل صادر',
    'سحب',
    'sent',
    'debited',
    'outgoing transfer',
    'withdrawal',
  ];

  /// تحليل نص إشعار. [providerHint] بييجي من اسم حزمة التطبيق
  /// (فلترة الـ Listener)، ولو null بنحاول نستنتج المزود من النص
  /// نفسه (حالة النص المشارك). [occurredAt] وقت الإشعار من النظام.
  ParsedImportedPayment? parse({
    required String title,
    required String body,
    String? providerHint,
    DateTime? occurredAt,
  }) {
    final String raw = '$title\n$body'.trim();
    if (raw.isEmpty) return null;

    final String normalized = _normalizeDigits(raw);
    final String lower = normalized.toLowerCase();

    // 1) OTP يترفض دايماً، حتى لو فيه مبلغ.
    for (final String marker in _otpMarkers) {
      if (lower.contains(marker)) return null;
    }

    // 2) الاتجاه لازم يكون واضح وغير ملتبس.
    final bool incoming = _containsAny(lower, _incomingMarkers);
    final bool outgoing = _containsAny(lower, _outgoingMarkers);
    if (incoming == outgoing) return null; // لا اتجاه، أو الاتنين معاً
    final String direction = incoming ? 'Incoming' : 'Outgoing';

    // 3) المبلغ: رقم جنب عملة أو كلمة مبلغ، ومش رقم الرصيد.
    final _AmountMatch? amountMatch = _extractAmount(normalized, lower);
    if (amountMatch == null || amountMatch.amount <= 0) return null;

    // 4) المزود: من الحزمة، أو من كلمات مفتاحية في النص.
    final String? provider = providerHint ?? _detectProvider(lower);
    if (provider == null || provider.isEmpty) return null;

    final String? senderPhone = _extractEgyptianPhone(normalized);
    final String? senderName = _extractSenderName(normalized);
    final String? reference = _extractReference(normalized);

    // 5) الثقة: اتجاه واضح + مبلغ بعملة + مزود معروف أساس القبول.
    double confidence = 0.35; // اتجاه صريح
    confidence += amountMatch.hasCurrency ? 0.35 : 0.2;
    confidence += providerHint != null ? 0.15 : 0.1;
    if (senderPhone != null || senderName != null) confidence += 0.1;
    if (reference != null) confidence += 0.05;
    if (confidence > 1) confidence = 1;
    if (confidence < minConfidence) return null;

    return ParsedImportedPayment(
      provider: provider,
      amount: amountMatch.amount,
      direction: direction,
      senderName: senderName,
      senderPhone: senderPhone,
      externalReference: reference,
      occurredAt: occurredAt ?? DateTime.now(),
      confidence: confidence,
    );
  }

  bool _containsAny(String text, List<String> markers) {
    for (final String marker in markers) {
      if (text.contains(marker)) return true;
    }
    return false;
  }

  String? _detectProvider(String lower) {
    if (lower.contains('فودافون كاش') ||
        lower.contains('vodafone cash') ||
        lower.contains('vf cash')) {
      return 'VodafoneCash';
    }
    if (lower.contains('إنستاباي') ||
        lower.contains('انستاباي') ||
        lower.contains('instapay')) {
      return 'InstaPay';
    }
    if (lower.contains('أورانج كاش') || lower.contains('orange cash')) {
      return 'OrangeCash';
    }
    if (lower.contains('اتصالات كاش') ||
        lower.contains('e& money') ||
        lower.contains('etisalat cash')) {
      return 'EtisalatCash';
    }
    return null;
  }

  /// أرقام عربية مشرقية/مغربية وفواصل عربية → أرقام لاتينية.
  String _normalizeDigits(String text) {
    const Map<String, String> digits = <String, String>{
      '٠': '0', '١': '1', '٢': '2', '٣': '3', '٤': '4',
      '٥': '5', '٦': '6', '٧': '7', '٨': '8', '٩': '9',
      '۰': '0', '۱': '1', '۲': '2', '۳': '3', '۴': '4',
      '۵': '5', '۶': '6', '۷': '7', '۸': '8', '۹': '9',
      '٫': '.', // فاصلة عشرية عربية
      '٬': ',', // فاصل آلاف عربي
    };
    final StringBuffer buffer = StringBuffer();
    for (final String ch in text.split('')) {
      buffer.write(digits[ch] ?? ch);
    }
    return buffer.toString();
  }

  _AmountMatch? _extractAmount(String text, String lower) {
    // رقم بمبلغ: 1,250.50 أو 500 أو ٥٠٠ (بعد التطبيع)
    const String number = r'(\d{1,3}(?:,\d{3})+(?:\.\d{1,2})?|\d+(?:\.\d{1,2})?)';
    const String currency = r'(?:جنيه|ج\.م|egp|le\b)';

    // أولوية 1: مبلغ + عملة (500 جنيه / EGP 500 / 500 EGP)
    final List<RegExp> currencyPatterns = <RegExp>[
      RegExp('$number\\s*$currency', caseSensitive: false),
      RegExp('$currency\\s*$number', caseSensitive: false),
    ];
    for (final RegExp pattern in currencyPatterns) {
      for (final RegExpMatch match in pattern.allMatches(text)) {
        if (_isBalanceContext(lower, match.start)) continue;
        final double? value = _parseNumber(match.group(1));
        if (value != null) return _AmountMatch(value, hasCurrency: true);
      }
    }

    // أولوية 2: مبلغ/قيمة + رقم من غير عملة صريحة
    final RegExp amountWord = RegExp(
      '(?:مبلغ|قيمة|amount of|amount)\\s*:?\\s*$number',
      caseSensitive: false,
    );
    for (final RegExpMatch match in amountWord.allMatches(text)) {
      if (_isBalanceContext(lower, match.start)) continue;
      final double? value = _parseNumber(match.group(1));
      if (value != null) return _AmountMatch(value, hasCurrency: false);
    }

    return null;
  }

  /// الرقم اللي قبله "رصيد" في نفس الجملة غالباً رصيد مش مبلغ عملية.
  bool _isBalanceContext(String lower, int matchStart) {
    final int from = matchStart - 24 < 0 ? 0 : matchStart - 24;
    final String before = lower.substring(from, matchStart);
    return before.contains('رصيد') || before.contains('balance');
  }

  double? _parseNumber(String? value) {
    if (value == null) return null;
    return double.tryParse(value.replaceAll(',', ''));
  }

  String? _extractEgyptianPhone(String text) {
    final RegExp phone = RegExp(r'(?:\+?20)?(01[0125]\d{8})');
    final RegExpMatch? match = phone.firstMatch(text);
    return match?.group(1);
  }

  String? _extractSenderName(String text) {
    // من أحمد محمد / المرسل: أحمد / from Ahmed Mohamed
    final List<RegExp> patterns = <RegExp>[
      RegExp(r'(?:المرسل|من)\s*:?\s*([\p{L}][\p{L}\s]{1,40}?)(?:\s+بمبلغ|\s+رقم|\.|،|,|\n|$)', unicode: true),
      RegExp(r'from\s+([A-Za-z][A-Za-z\s]{1,40}?)(?:\s+amount|\.|,|\n|$)', caseSensitive: false),
    ];
    for (final RegExp pattern in patterns) {
      final RegExpMatch? match = pattern.firstMatch(text);
      final String? name = match?.group(1)?.trim();
      if (name != null && name.length >= 2 && !_looksLikeAmount(name)) {
        return name;
      }
    }
    return null;
  }

  bool _looksLikeAmount(String value) {
    return RegExp(r'^[\d\s.,]+$').hasMatch(value);
  }

  String? _extractReference(String text) {
    final RegExp pattern = RegExp(
      r'(?:رقم العملية|الرقم المرجعي|مرجع|reference|ref\.?|transaction id|txn\.? id)\s*:?\s*#?\s*([A-Za-z0-9\-]{4,32})',
      caseSensitive: false,
    );
    return pattern.firstMatch(text)?.group(1);
  }
}

class _AmountMatch {
  final double amount;
  final bool hasCurrency;
  const _AmountMatch(this.amount, {required this.hasCurrency});
}
