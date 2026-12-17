import 'package:mizan/app/services/notification_text_builder.dart';
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// VoiceLoopPolicy — منطق حلقة المحادثة الصوتية (نقي وقابل للاختبار)
///
/// بيقرر: إمتى ميزان يرجع يسمع بعد ما ينطق الرد، وإزاي يفسّر كلام
/// المستخدم وهو مستني تأكيد (أكّد/لأ/تعديل/خلاص)، وإزاي يجهّز نص
/// الإشعار الناطق مع احترام الخصوصية.
/// ─────────────────────────────────────────────────────────────────────────────

/// نتيجة تفسير كلام المستخدم أثناء انتظار تأكيد إجراء.
enum VoiceConfirmationIntent { confirm, cancel, modify, stop }

class VoiceLoopPolicy {
  VoiceLoopPolicy._();

  /// الردود اللي بعد نطقها ميزان يرجع يسمع تلقائياً:
  /// سؤال توضيحي أو كارت تأكيد. غير كده الحلقة بتقف بعد النطق.
  static bool shouldResumeListening(AssistantReplyType type) {
    return type == AssistantReplyType.question ||
        type == AssistantReplyType.clarification ||
        type == AssistantReplyType.confirmation;
  }

  /// هل النص ده أمر إنهاء المحادثة؟ ("خلاص"، "كفاية"، ...)
  static bool isStopPhrase(String text) {
    final String normalized = normalizeArabic(text);
    if (normalized.isEmpty) return false;
    const Set<String> stopPhrases = <String>{
      'خلاص',
      'كفايه',
      'بس كده',
      'شكرا خلاص',
      'اقفل',
      'انهي',
      'انهاء',
      'وقف',
      'stop',
    };
    return stopPhrases.contains(normalized);
  }

  /// تفسير كلام المستخدم وهو مستني تأكيد:
  /// تأكيد صريح → confirm، رفض صريح → cancel، إنهاء → stop،
  /// وأي كلام تاني (زي "خليها 2500") → modify يتبعت للباك إند كتعديل.
  static VoiceConfirmationIntent classifyConfirmation(String text) {
    final String normalized = normalizeArabic(text);
    if (normalized.isEmpty) return VoiceConfirmationIntent.modify;
    if (isStopPhrase(normalized)) return VoiceConfirmationIntent.stop;

    final List<String> tokens = normalized.split(' ');
    final String first = tokens.first;

    const Set<String> cancelWords = <String>{
      'لا',
      'لاء',
      'الغي',
      'الغاء',
      'كنسل',
      'بلاش',
      'متعملش',
      'cancel',
    };
    if (cancelWords.contains(normalized) || cancelWords.contains(first)) {
      return VoiceConfirmationIntent.cancel;
    }

    const Set<String> confirmWords = <String>{
      'اكد',
      'تاكيد',
      'تمام',
      'ايوه',
      'ايوا',
      'نعم',
      'موافق',
      'ماشي',
      'نفذ',
      'اعتمد',
      'صح',
      'confirm',
      'yes',
      'ok',
    };
    if (confirmWords.contains(normalized) || confirmWords.contains(first)) {
      return VoiceConfirmationIntent.confirm;
    }

    return VoiceConfirmationIntent.modify;
  }

  /// توحيد النص العربي للمقارنة: همزات وتاء مربوطة وألف مقصورة وتشكيل.
  static String normalizeArabic(String text) {
    String result = text.trim().toLowerCase();
    // إزالة التشكيل والتطويل
    result = result.replaceAll(RegExp(r'[ً-ٰٟـ]'), '');
    result = result
        .replaceAll(RegExp(r'[إأآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ئ', 'ي');
    // إزالة علامات الترقيم
    result = result.replaceAll(RegExp(r'[^\w\s\u0600-\u06FF]'), ' ');
    result = result.replaceAll(RegExp(r'\s+'), ' ').trim();
    return result;
  }

  /// تجهيز نص الرد للنطق: شيل تنسيق ماركداون ورموز، وقصّر النص الطويل.
  static String cleanForSpeech(String text, {int maxLength = 600}) {
    String result = text
        .replaceAll(RegExp(r'[*#`_~]'), '')
        .replaceAll(RegExp(r'^[•\-\s]+', multiLine: true), '')
        .replaceAll(
          RegExp(
            r'[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}]',
            unicode: true,
          ),
          '',
        )
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (result.length > maxLength) {
      result = '${result.substring(0, maxLength).trim()}...';
    }
    return result;
  }

  /// هل الإشعار ده مهم لدرجة النطق؟ بنعتمد على بيانات الباك إند أولاً
  /// (important/type) وبعدين كلمات مفتاحية في العنوان/النص.
  static bool isImportantNotification({
    required Map<String, dynamic> data,
    required String title,
    required String body,
  }) {
    final String important = (data['important'] ?? '').toString();
    if (important == 'true' || important == '1') return true;

    final String type = (data['type'] ?? '').toString().toLowerCase();
    const Set<String> importantTypes = <String>{
      'installment_due',
      'installment_overdue',
      'payment_received',
      'morning_briefing',
      'reminder',
    };
    if (importantTypes.contains(type)) return true;

    final String haystack = normalizeArabic('$title $body');
    const List<String> keywords = <String>[
      'متاخر',
      'استحقاق',
      'مستحق',
      'دفع قسط',
      'تحويل',
      'ملخص اليوم',
    ];
    return keywords.any(haystack.contains);
  }

  /// بناء نص الإشعار الناطق من عنوان/متن الباك إند كما هما، مع:
  /// - شيل تواريخ ISO (ما تتنطقش أرقام خام).
  /// - إخفاء المبالغ بس لو إعداد الخصوصية مفعّل — الأيام والأعداد
  ///   الصغيرة (زي «متأخر 6 أيام») بتفضل زي ما هي.
  /// - تنسيق المبالغ الظاهرة بفواصل آلاف + «جنيه» لقراءة أوضح.
  static String buildSpokenNotificationText({
    required String title,
    required String body,
    required bool hideAmounts,
  }) {
    final String cleanTitle = _stripIsoDates(
      title,
    ).replaceAll(RegExp(r'[.。:：]+$'), '');
    final String cleanBody = _stripIsoDates(body);

    String text = cleanTitle.isEmpty
        ? 'ميزان'
        : cleanTitle.startsWith('ميزان')
        ? cleanTitle
        : 'ميزان: $cleanTitle';
    if (cleanBody.isNotEmpty) {
      text = '$text. $cleanBody';
    } else {
      // عنوان بس من غير متن: خطوة جاية واحدة بدل ما النطق يقف فجأة.
      text = '$text. افتح ميزان عشان تشوف التفاصيل.';
    }
    text = _formatOrHideAmounts(text, hideAmounts: hideAmounts);
    return cleanForSpeech(text, maxLength: 300);
  }

  /// شيل أي تاريخ ISO (2026-12-20 أو مع وقت) من النص المنطوق.
  static String _stripIsoDates(String text) {
    return text
        .replaceAll(
          RegExp(r'\d{4}-\d{2}-\d{2}([T ]\d{2}:\d{2}(:\d{2})?)?'),
          '',
        )
        .replaceAll(RegExp(r'\s+'), ' ')
        .replaceAllMapped(
          RegExp(r'\s+([.،])'),
          (Match match) => match.group(1) ?? '',
        )
        .trim();
  }

  /// إخفاء/تنسيق المبالغ في النص المنطوق: الرقم بيعتبر مبلغ لو
  /// جنبه عملة، أو قيمته 100 فأكتر. غير كده (أيام، أعداد) بيعدي.
  static String _formatOrHideAmounts(
    String text, {
    required bool hideAmounts,
  }) {
    return text.replaceAllMapped(
      RegExp(r'([\d٠-٩]+(?:[,\.][\d٠-٩]+)*)\s*(جنيه|ج\.م|EGP)?'),
      (Match match) {
        final String rawNumber = match.group(1) ?? '';
        final bool hasCurrency = match.group(2) != null;
        final double? value = double.tryParse(
          _toWesternDigits(rawNumber).replaceAll(',', ''),
        );
        if (value == null) return match.group(0) ?? '';
        final bool isAmount = hasCurrency || value >= 100;
        if (!isAmount) return match.group(0) ?? '';
        if (hideAmounts) return 'مبلغ مالي';
        if (!hasCurrency) return match.group(0) ?? '';
        return NotificationTextBuilder.amountWithCurrency(value);
      },
    );
  }

  static String _toWesternDigits(String text) {
    const String arabicDigits = '٠١٢٣٤٥٦٧٨٩';
    return text.replaceAllMapped(
      RegExp(r'[٠-٩]'),
      (Match match) =>
          arabicDigits.indexOf(match.group(0) ?? '').toString(),
    );
  }
}
