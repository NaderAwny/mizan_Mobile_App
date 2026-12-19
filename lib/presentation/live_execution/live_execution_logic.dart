import 'package:mizan/domain/model/raas/agent_step.dart';

/// منطق «العرض الحي» النقي: خطة خطوات بتتنفذ قدام صاحب المحل على
/// الشاشات الحقيقية (عملاء ← إضافة عميل ← معاملات ← مبلغ/وقت/تاريخ)،
/// مع إيقاف مؤقت للتعديل وتأكيد قبل التنفيذ المالي.

enum LiveStepKind {
  backendStep,
  openCustomers,
  typeCustomer,
  openTransactions,
  typeAmount,
  typeDateTime,
  awaitConfirm,
  executing,
  done,
}

enum LiveStepStatus { pending, running, done, failed, paused }

class LiveStep {
  final String title;
  final String agent;
  final LiveStepKind kind;
  final LiveStepStatus status;

  const LiveStep({
    required this.title,
    this.agent = '',
    required this.kind,
    this.status = LiveStepStatus.pending,
  });

  LiveStep copyWith({LiveStepStatus? status}) => LiveStep(
        title: title,
        agent: agent,
        kind: kind,
        status: status ?? this.status,
      );
}

/// بيانات العملية المالية المستخرجة من ملخص العملية المعلقة.
class LiveFinancialDraft {
  final String customerName;
  final double? amount;
  final DateTime dateTime;

  LiveFinancialDraft({
    this.customerName = '',
    this.amount,
    DateTime? dateTime,
  }) : dateTime = dateTime ?? DateTime.now();

  LiveFinancialDraft copyWith({
    String? customerName,
    double? amount,
    DateTime? dateTime,
  }) {
    return LiveFinancialDraft(
      customerName: customerName ?? this.customerName,
      amount: amount ?? this.amount,
      dateTime: dateTime ?? this.dateTime,
    );
  }

  /// أمر نصي مصحح يتبعت للمساعد لو صاحب المحل عدّل في النص —
  /// لأن العملية المعلقة على السيرفر مش بتتعدل، بتتلغي وتتعمل من جديد.
  String toCorrectedCommand() {
    final String amountText =
        amount == null ? '' : ' بمبلغ ${amount!.round()} جنيه';
    final String nameText =
        customerName.trim().isEmpty ? '' : ' للعميل ${customerName.trim()}';
    return 'سجّل عملية بيع$nameText$amountText';
  }
}

/// استخراج الاسم والمبلغ من ملخص زي «بيع للعميل أحمد بمبلغ 1,500 جنيه».
LiveFinancialDraft parseFinancialDraft(String summary, {DateTime? now}) {
  double? amount;
  final RegExp amountRe = RegExp(r'([0-9٠-٩][0-9٠-٩,٬.]*)\s*(?:جنيه|ج\.م|EGP)?');
  // نفضّل الرقم اللي جنبه عملة أو بعد «مبلغ».
  final RegExpMatch? withCurrency = RegExp(
    r'(?:مبلغ\s*)?([0-9٠-٩][0-9٠-٩,٬.]*)\s*(?:جنيه|ج\.م|EGP)',
  ).firstMatch(summary);
  final RegExpMatch? afterWord =
      RegExp(r'مبلغ\s*([0-9٠-٩][0-9٠-٩,٬.]*)').firstMatch(summary);
  final String? rawAmount =
      withCurrency?.group(1) ?? afterWord?.group(1) ?? amountRe.firstMatch(summary)?.group(1);
  if (rawAmount != null) {
    amount = double.tryParse(_normalizeDigits(rawAmount).replaceAll(',', ''));
  }

  String name = '';
  final RegExpMatch? nameMatch = RegExp(
    r'(?:للعميل|العميل|عميل|لـ|ل)\s+([^\d،,.]+?)(?:\s+بمبلغ|\s+بـ|\s*$)',
  ).firstMatch(summary);
  if (nameMatch != null) {
    name = nameMatch.group(1)?.trim() ?? '';
    // تنضيف كلمات مش أسماء.
    name = name.replaceAll(RegExp(r'\s+(بمبلغ|جنيه|بيع|شراء)$'), '').trim();
    if (name.length > 40) name = '';
  }

  return LiveFinancialDraft(
    customerName: name,
    amount: amount,
    dateTime: now ?? DateTime.now(),
  );
}

String _normalizeDigits(String s) {
  const String arabic = '٠١٢٣٤٥٦٧٨٩';
  final StringBuffer out = StringBuffer();
  for (final int rune in s.runes) {
    final String ch = String.fromCharCode(rune);
    final int idx = arabic.indexOf(ch);
    out.write(idx >= 0 ? idx.toString() : (ch == '٬' ? ',' : ch));
  }
  return out.toString();
}

/// بناء خطة العرض الحي: خطوات الباك إند (لو موجودة) كبداية، وبعدها
/// التنقل والإدخال المرئي، وبوابة تأكيد قبل أي تنفيذ مالي.
List<LiveStep> buildLivePlan({
  required List<AgentStep> backendSteps,
  required bool hasPendingFinancialAction,
  required LiveFinancialDraft draft,
}) {
  final List<LiveStep> steps = <LiveStep>[
    for (final AgentStep s in backendSteps)
      LiveStep(
        title: s.title,
        agent: s.agent,
        kind: LiveStepKind.backendStep,
        status: s.status == AgentStepStatus.done
            ? LiveStepStatus.done
            : LiveStepStatus.pending,
      ),
  ];

  if (hasPendingFinancialAction) {
    steps.addAll(<LiveStep>[
      const LiveStep(
        title: 'فتح صفحة العملاء',
        agent: 'المحاسب',
        kind: LiveStepKind.openCustomers,
      ),
      LiveStep(
        title: draft.customerName.isEmpty
            ? 'إضافة العميل'
            : 'إضافة العميل ${draft.customerName}',
        agent: 'المحاسب',
        kind: LiveStepKind.typeCustomer,
      ),
      const LiveStep(
        title: 'فتح صفحة المعاملات',
        agent: 'المحاسب',
        kind: LiveStepKind.openTransactions,
      ),
      LiveStep(
        title: draft.amount == null
            ? 'إدخال المبلغ'
            : 'إدخال المبلغ ${draft.amount!.round()} جنيه',
        agent: 'المحاسب',
        kind: LiveStepKind.typeAmount,
      ),
      const LiveStep(
        title: 'إدخال الوقت والتاريخ',
        agent: 'المحاسب',
        kind: LiveStepKind.typeDateTime,
      ),
      const LiveStep(
        title: 'تأكيدك قبل التنفيذ المالي',
        agent: 'المدير',
        kind: LiveStepKind.awaitConfirm,
      ),
    ]);
  }
  return steps;
}

/// حالة آلة العرض الحي النقية — الانتقالات قابلة للاختبار من غير UI.
class LiveExecutionMachine {
  final List<LiveStep> steps;
  final int currentIndex;
  final bool paused;
  final bool cancelled;
  final bool edited;

  const LiveExecutionMachine({
    this.steps = const <LiveStep>[],
    this.currentIndex = -1,
    this.paused = false,
    this.cancelled = false,
    this.edited = false,
  });

  bool get isActive =>
      steps.isNotEmpty && !cancelled && currentIndex < steps.length;

  LiveStep? get currentStep =>
      (currentIndex >= 0 && currentIndex < steps.length)
          ? steps[currentIndex]
          : null;

  bool get awaitingConfirmation =>
      currentStep?.kind == LiveStepKind.awaitConfirm && !paused;

  bool get isFinished => steps.isNotEmpty && currentIndex >= steps.length;

  LiveExecutionMachine start() {
    if (steps.isEmpty) return this;
    return _withStepStatus(0, LiveStepStatus.running)
        .copyWith(currentIndex: 0);
  }

  /// تقدّم خطوة: الحالية تخلص واللي بعدها تبدأ. واقف عند بوابة التأكيد
  /// وعند الإيقاف المؤقت — مفيش تقدّم تلقائي بعدهم.
  LiveExecutionMachine advance() {
    if (!isActive || paused) return this;
    if (currentStep?.kind == LiveStepKind.awaitConfirm) return this;
    LiveExecutionMachine next =
        _withStepStatus(currentIndex, LiveStepStatus.done);
    final int nextIndex = currentIndex + 1;
    if (nextIndex < steps.length) {
      next = next._withStepStatus(nextIndex, LiveStepStatus.running);
    }
    return next.copyWith(currentIndex: nextIndex);
  }

  LiveExecutionMachine pause() {
    if (!isActive) return this;
    return _withStepStatus(currentIndex, LiveStepStatus.paused)
        .copyWith(paused: true);
  }

  LiveExecutionMachine resume({bool edited = false}) {
    if (!isActive) return this;
    return _withStepStatus(currentIndex, LiveStepStatus.running)
        .copyWith(paused: false, edited: this.edited || edited);
  }

  /// تأكيد التنفيذ المالي: بيعدي بوابة التأكيد بس.
  LiveExecutionMachine confirmFinancial() {
    if (currentStep?.kind != LiveStepKind.awaitConfirm || paused) return this;
    LiveExecutionMachine next =
        _withStepStatus(currentIndex, LiveStepStatus.done);
    final int nextIndex = currentIndex + 1;
    if (nextIndex < steps.length) {
      next = next._withStepStatus(nextIndex, LiveStepStatus.running);
    }
    return next.copyWith(currentIndex: nextIndex);
  }

  LiveExecutionMachine cancel() => copyWith(cancelled: true, paused: false);

  LiveExecutionMachine _withStepStatus(int index, LiveStepStatus status) {
    if (index < 0 || index >= steps.length) return this;
    final List<LiveStep> updated = List<LiveStep>.from(steps);
    updated[index] = updated[index].copyWith(status: status);
    return copyWith(steps: updated);
  }

  LiveExecutionMachine copyWith({
    List<LiveStep>? steps,
    int? currentIndex,
    bool? paused,
    bool? cancelled,
    bool? edited,
  }) {
    return LiveExecutionMachine(
      steps: steps ?? this.steps,
      currentIndex: currentIndex ?? this.currentIndex,
      paused: paused ?? this.paused,
      cancelled: cancelled ?? this.cancelled,
      edited: edited ?? this.edited,
    );
  }
}
