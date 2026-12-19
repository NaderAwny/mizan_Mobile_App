import 'package:mizan/domain/model/raas/egyptian_phone.dart';

/// نوع عملية سطر الدفتر. `unknown` = الباك إند ما قالش النوع أو قال
/// قيمة مش معروفة — السطر ده ما يتسجلش لحد ما صاحب المحل يختار النوع.
enum LedgerOperationType {
  sale,
  purchase,
  unknown;

  /// قيمة العقد مع الباك إند الحالي للمعاملات.
  String get apiValue => switch (this) {
        LedgerOperationType.sale => 'Sale',
        LedgerOperationType.purchase => 'Purchase',
        LedgerOperationType.unknown => '',
      };

  String get label => switch (this) {
        LedgerOperationType.sale => 'بيع بالأجل',
        LedgerOperationType.purchase => 'شراء بالأجل',
        LedgerOperationType.unknown => 'النوع ناقص',
      };

  /// قراءة مرنة من الباك إند: Sale/Purchase أو بيع/شراء أو 1/2.
  static LedgerOperationType fromRaw(Object? raw) {
    final String clean = raw?.toString().trim().toLowerCase() ?? '';
    if (clean.isEmpty) return LedgerOperationType.unknown;
    if (clean == 'sale' || clean == 'sales' || clean == '1' ||
        clean.contains('بيع')) {
      return LedgerOperationType.sale;
    }
    if (clean == 'purchase' || clean == 'purchases' || clean == '2' ||
        clean.contains('شراء') || clean.contains('مشتر')) {
      return LedgerOperationType.purchase;
    }
    return LedgerOperationType.unknown;
  }
}

/// مشكلة واحدة في سطر دفتر لازم صاحب المحل يكمّلها قبل التسجيل.
enum LedgerIssue {
  missingName,
  missingType,
  invalidAmount,
  invalidInstallments,
  missingPhoneForFollowUp,
  invalidPhone;

  String get message => switch (this) {
        LedgerIssue.missingName => 'اسم العميل ناقص — اكتبه',
        LedgerIssue.missingType => 'نوع العملية ناقص — اختار بيع أو شراء',
        LedgerIssue.invalidAmount => 'المبلغ ناقص أو مش موجب — صحّحه',
        LedgerIssue.invalidInstallments => 'عدد الأقساط لازم يكون ١ على الأقل',
        LedgerIssue.missingPhoneForFollowUp =>
          'المتابعة مفعّلة ومفيش رقم تليفون — ضيف الرقم أو اقفل المتابعة',
        LedgerIssue.invalidPhone =>
          'رقم التليفون مش رقم موبايل مصري صحيح (٠١xxxxxxxxx) — صحّحه عشان المتابعة توصله',
      };
}

/// سطر واحد مقروء من صورة الدفتر الورقي (POST /api/ledger/scan).
/// مفيش تسجيل تلقائي أبداً: السطر بيعدي على مراجعة وتصحيح وتأكيد صريح.
class LedgerLine {
  final String id;
  final String customerName;
  final String phoneNumber;
  final LedgerOperationType operationType;

  /// إجمالي الدين. لو الباك إند رجّع صفر وبعت installmentAmount بس،
  /// الإجمالي بيتحسب من القسط × العدد (effectiveAmount).
  final double amount;
  final int installmentsCount;
  final double installmentAmount;
  final DateTime? dueDate;
  final bool isOverdue;

  /// ثقة القراءة 0..1 من الباك إند.
  final double confidence;
  final String note;

  /// هل صاحب المحل عايز متابعة/تذكير يوصل للعميل ده؟ لو مفعّلة،
  /// الرقم المصري الصحيح شرط للتسجيل.
  final bool followUpEnabled;

  const LedgerLine({
    required this.id,
    this.customerName = '',
    this.phoneNumber = '',
    this.operationType = LedgerOperationType.unknown,
    this.amount = 0,
    this.installmentsCount = 1,
    this.installmentAmount = 0,
    this.dueDate,
    this.isOverdue = false,
    this.confidence = 1,
    this.note = '',
    this.followUpEnabled = false,
  });

  static const double lowConfidenceThreshold = 0.7;

  bool get isLowConfidence => confidence < lowConfidenceThreshold;

  double get effectiveAmount {
    if (amount > 0) return amount;
    if (installmentAmount > 0 && installmentsCount > 0) {
      return installmentAmount * installmentsCount;
    }
    return 0;
  }

  bool get hasPhone => phoneNumber.trim().isNotEmpty;
  bool get phoneIsValid => isValidEgyptianMobile(phoneNumber);

  /// كل اللي ناقص/غلط في السطر — فاضية يعني السطر جاهز للتسجيل
  /// (بعد تأكيد المراجعة طبعاً).
  List<LedgerIssue> get issues {
    final List<LedgerIssue> found = <LedgerIssue>[];
    if (customerName.trim().isEmpty) found.add(LedgerIssue.missingName);
    if (operationType == LedgerOperationType.unknown) {
      found.add(LedgerIssue.missingType);
    }
    if (effectiveAmount <= 0) found.add(LedgerIssue.invalidAmount);
    if (installmentsCount < 1) found.add(LedgerIssue.invalidInstallments);
    if (followUpEnabled && !hasPhone) {
      found.add(LedgerIssue.missingPhoneForFollowUp);
    } else if (hasPhone && !phoneIsValid) {
      // رقم موجود بس غلط: المتابعة هتروح لحد تاني أو ما توصلش — يقف.
      found.add(LedgerIssue.invalidPhone);
    }
    return found;
  }

  bool get isValid => issues.isEmpty;

  /// أول مشكلة بس — للتوافق مع أي عرض مختصر.
  String? get validationError =>
      issues.isEmpty ? null : issues.first.message;

  LedgerLine copyWith({
    String? customerName,
    String? phoneNumber,
    LedgerOperationType? operationType,
    double? amount,
    int? installmentsCount,
    double? installmentAmount,
    DateTime? dueDate,
    bool clearDueDate = false,
    bool? isOverdue,
    double? confidence,
    String? note,
    bool? followUpEnabled,
  }) {
    return LedgerLine(
      id: id,
      customerName: customerName ?? this.customerName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      operationType: operationType ?? this.operationType,
      amount: amount ?? this.amount,
      installmentsCount: installmentsCount ?? this.installmentsCount,
      installmentAmount: installmentAmount ?? this.installmentAmount,
      dueDate: clearDueDate ? null : (dueDate ?? this.dueDate),
      isOverdue: isOverdue ?? this.isOverdue,
      confidence: confidence ?? this.confidence,
      note: note ?? this.note,
      followUpEnabled: followUpEnabled ?? this.followUpEnabled,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is LedgerLine &&
      other.id == id &&
      other.customerName == customerName &&
      other.phoneNumber == phoneNumber &&
      other.operationType == operationType &&
      other.amount == amount &&
      other.installmentsCount == installmentsCount &&
      other.installmentAmount == installmentAmount &&
      other.dueDate == dueDate &&
      other.isOverdue == isOverdue &&
      other.confidence == confidence &&
      other.note == note &&
      other.followUpEnabled == followUpEnabled;

  @override
  int get hashCode => Object.hash(
        id,
        customerName,
        phoneNumber,
        operationType,
        amount,
        installmentsCount,
        installmentAmount,
        dueDate,
        isOverdue,
        confidence,
        note,
        followUpEnabled,
      );
}

/// نتيجة تسجيل سطر واحد بعد «سجّل الكل» — نجاح أو فشل بسبب واضح.
class LedgerLineResult {
  final String lineId;
  final String customerName;
  final bool success;
  final String message;

  const LedgerLineResult({
    required this.lineId,
    required this.customerName,
    required this.success,
    required this.message,
  });
}

/// منطق بوابة المراجعة النقي: «سجّل الكل» مقفول لحد ما صاحب المحل
/// يؤكد إنه راجع، وكل السطور صالحة.
bool canRegisterLedger({
  required List<LedgerLine> lines,
  required bool reviewConfirmed,
  required bool isRegistering,
}) {
  if (!reviewConfirmed || isRegistering) return false;
  if (lines.isEmpty) return false;
  return lines.every((LedgerLine l) => l.isValid);
}

int lowConfidenceCount(List<LedgerLine> lines) =>
    lines.where((LedgerLine l) => l.isLowConfidence).length;

/// عدد السطور اللي فيها حاجة ناقصة/غلط لازم تتكمّل.
int invalidLedgerCount(List<LedgerLine> lines) =>
    lines.where((LedgerLine l) => !l.isValid).length;

double ledgerTotal(List<LedgerLine> lines) => lines.fold<double>(
      0,
      (double sum, LedgerLine l) => sum + l.effectiveAmount,
    );

/// قراءة مبلغ مكتوب بأرقام عربية أو إنجليزية، مع فواصل آلاف اختيارية.
/// بترجع null لو النص مش رقم أصلاً.
double? parseLedgerNumber(String raw) {
  final StringBuffer buffer = StringBuffer();
  for (final int unit in raw.trim().codeUnits) {
    if (unit >= 0x0660 && unit <= 0x0669) {
      buffer.writeCharCode(0x30 + unit - 0x0660);
    } else if (unit >= 0x06F0 && unit <= 0x06F9) {
      buffer.writeCharCode(0x30 + unit - 0x06F0);
    } else if (unit == 0x066B) {
      buffer.write('.'); // ٫ فاصلة عشرية عربية
    } else {
      buffer.writeCharCode(unit);
    }
  }
  final String clean =
      buffer.toString().replaceAll(',', '').replaceAll('٬', '').trim();
  if (clean.isEmpty) return null;
  return double.tryParse(clean);
}
