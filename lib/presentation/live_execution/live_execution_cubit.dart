import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/domain/model/raas/agent_step.dart';
import 'package:mizan/presentation/live_execution/live_execution_logic.dart';

class LiveExecutionState {
  final LiveExecutionMachine machine;
  final LiveFinancialDraft draft;

  /// النص اللي بيظهر بيُكتب حرف حرف فوق الشاشة الحقيقية (محاكاة إدخال).
  final String typedText;
  final String typedLabel;
  final bool visible;

  const LiveExecutionState({
    this.machine = const LiveExecutionMachine(),
    required this.draft,
    this.typedText = '',
    this.typedLabel = '',
    this.visible = false,
  });

  LiveExecutionState copyWith({
    LiveExecutionMachine? machine,
    LiveFinancialDraft? draft,
    String? typedText,
    String? typedLabel,
    bool? visible,
  }) {
    return LiveExecutionState(
      machine: machine ?? this.machine,
      draft: draft ?? this.draft,
      typedText: typedText ?? this.typedText,
      typedLabel: typedLabel ?? this.typedLabel,
      visible: visible ?? this.visible,
    );
  }
}

/// متحكم العرض الحي: بيمشي بالخطوات قدام صاحب المحل على الشاشات
/// الحقيقية (push لصفحة العملاء ثم المعاملات) من غير ما يكسر التنقل —
/// الـ overlay مرسوم فوق الـ router، والرجوع pop بعدد الصفحات اللي فتحها.
/// التنفيذ المالي نفسه مش بيحصل إلا بعد تأكيد صريح من بوابة التأكيد.
class LiveExecutionCubit extends Cubit<LiveExecutionState> {
  LiveExecutionCubit()
      : super(LiveExecutionState(draft: LiveFinancialDraft()));

  Timer? _timer;
  int _pushedPages = 0;
  Future<void> Function()? _onConfirmFinancial;
  Future<void> Function()? _onCancelFinancial;
  Future<void> Function(String correctedCommand)? _onEditedCommand;

  bool get isRunning => state.visible && state.machine.isActive;

  void start({
    required List<AgentStep> backendSteps,
    required bool hasPendingFinancialAction,
    required String pendingSummary,
    Future<void> Function()? onConfirmFinancial,
    Future<void> Function()? onCancelFinancial,
    Future<void> Function(String correctedCommand)? onEditedCommand,
  }) {
    if (isRunning) return;
    _onConfirmFinancial = onConfirmFinancial;
    _onCancelFinancial = onCancelFinancial;
    _onEditedCommand = onEditedCommand;
    _pushedPages = 0;

    final LiveFinancialDraft draft = parseFinancialDraft(pendingSummary);
    final List<LiveStep> plan = buildLivePlan(
      backendSteps: backendSteps,
      hasPendingFinancialAction: hasPendingFinancialAction,
      draft: draft,
    );
    if (plan.isEmpty) return;

    emit(
      LiveExecutionState(
        machine: LiveExecutionMachine(steps: plan).start(),
        draft: draft,
        visible: true,
      ),
    );
    _scheduleCurrent();
  }

  void _scheduleCurrent() {
    _timer?.cancel();
    final LiveStep? step = state.machine.currentStep;
    if (step == null || state.machine.paused) return;

    switch (step.kind) {
      case LiveStepKind.openCustomers:
        _pushIfNeeded(Routes.customersRoute);
        _after(const Duration(milliseconds: 900), _advance);
      case LiveStepKind.openTransactions:
        _pushIfNeeded(Routes.transactionsRoute);
        _after(const Duration(milliseconds: 900), _advance);
      case LiveStepKind.typeCustomer:
        _typeText('اسم العميل', state.draft.customerName, _advance);
      case LiveStepKind.typeAmount:
        final String amount = state.draft.amount == null
            ? ''
            : '${state.draft.amount!.round()} جنيه';
        _typeText('المبلغ', amount, _advance);
      case LiveStepKind.typeDateTime:
        _typeText('الوقت والتاريخ', _formatDateTime(state.draft.dateTime),
            _advance);
      case LiveStepKind.awaitConfirm:
        // بوابة التأكيد: واقفين لحد ما صاحب المحل يأكد أو يلغي.
        emit(state.copyWith(typedText: '', typedLabel: ''));
      case LiveStepKind.backendStep:
      case LiveStepKind.executing:
      case LiveStepKind.done:
        _after(const Duration(milliseconds: 650), _advance);
    }
  }

  void _pushIfNeeded(String route) {
    final String location =
        AppRouter.router.routerDelegate.currentConfiguration.uri.path;
    if (location != route) {
      AppRouter.router.push(route);
      _pushedPages++;
    }
  }

  void _typeText(String label, String text, void Function() onDone) {
    emit(state.copyWith(typedLabel: label, typedText: ''));
    if (text.isEmpty) {
      _after(const Duration(milliseconds: 500), onDone);
      return;
    }
    int index = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 70), (Timer t) {
      if (state.machine.paused || state.machine.cancelled) {
        t.cancel();
        return;
      }
      index++;
      emit(state.copyWith(typedText: text.substring(0, index)));
      if (index >= text.length) {
        t.cancel();
        _after(const Duration(milliseconds: 450), onDone);
      }
    });
  }

  void _after(Duration delay, void Function() action) {
    _timer?.cancel();
    _timer = Timer(delay, () {
      if (!state.machine.paused && !state.machine.cancelled) action();
    });
  }

  void _advance() {
    final LiveExecutionMachine next = state.machine.advance();
    emit(state.copyWith(machine: next));
    if (next.isFinished) {
      _finish();
    } else {
      _scheduleCurrent();
    }
  }

  /// إيقاف مؤقت للتعديل في النص.
  void pause() {
    _timer?.cancel();
    emit(state.copyWith(machine: state.machine.pause()));
  }

  void resume({LiveFinancialDraft? editedDraft}) {
    final bool edited = editedDraft != null &&
        (editedDraft.customerName != state.draft.customerName ||
            editedDraft.amount != state.draft.amount);
    emit(
      state.copyWith(
        machine: state.machine.resume(edited: edited),
        draft: editedDraft ?? state.draft,
      ),
    );
    _scheduleCurrent();
  }

  /// تأكيد التنفيذ المالي من البوابة. لو اتعدل في النص، العملية المعلقة
  /// بتتلغي ويتبعت أمر مصحح بدل تنفيذ أعمى بالقيم القديمة.
  Future<void> confirmFinancial() async {
    if (!state.machine.awaitingConfirmation) return;
    emit(state.copyWith(machine: state.machine.confirmFinancial()));
    if (state.machine.edited && _onEditedCommand != null) {
      await _onCancelFinancial?.call();
      await _onEditedCommand!(state.draft.toCorrectedCommand());
    } else {
      await _onConfirmFinancial?.call();
    }
    _finish();
  }

  Future<void> cancelAll() async {
    _timer?.cancel();
    emit(state.copyWith(machine: state.machine.cancel()));
    await _onCancelFinancial?.call();
    _finish();
  }

  /// إخفاء العرض بس من غير إلغاء العملية (تفضل في الشات للتأكيد).
  void dismiss() {
    _timer?.cancel();
    _popPushedPages();
    emit(state.copyWith(visible: false));
  }

  void _finish() {
    _timer?.cancel();
    _popPushedPages();
    emit(state.copyWith(visible: false, typedText: '', typedLabel: ''));
  }

  void _popPushedPages() {
    for (int i = 0; i < _pushedPages; i++) {
      if (AppRouter.router.canPop()) AppRouter.router.pop();
    }
    _pushedPages = 0;
  }

  String _formatDateTime(DateTime dt) {
    final String day = dt.day.toString().padLeft(2, '0');
    final String month = dt.month.toString().padLeft(2, '0');
    final String hour = dt.hour.toString().padLeft(2, '0');
    final String minute = dt.minute.toString().padLeft(2, '0');
    return '$day/$month/${dt.year} — $hour:$minute';
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
