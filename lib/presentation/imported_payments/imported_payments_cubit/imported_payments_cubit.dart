import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/payment_capture_service.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';
import 'package:mizan/domain/use_case/imported_payment/confirm_imported_payment_use_case.dart';
import 'package:mizan/domain/use_case/imported_payment/get_pending_imported_payments_use_case.dart';
import 'package:mizan/domain/use_case/imported_payment/ignore_imported_payment_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/imported_payments/imported_payments_cubit/imported_payments_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class ImportedPaymentsCubit extends Cubit<ImportedPaymentsState> {
  final GetPendingImportedPaymentsUseCase _getPendingUseCase;
  final ConfirmImportedPaymentUseCase _confirmUseCase;
  final IgnoreImportedPaymentUseCase _ignoreUseCase;

  ImportedPaymentsCubit(
    this._getPendingUseCase,
    this._confirmUseCase,
    this._ignoreUseCase,
  ) : super(const ImportedPaymentsState());

  // ── قائمة العمليات الواصلة ────────────────────────────────────────────
  Future<void> getPending({bool silent = false}) async {
    if (isClosed) return;
    if (!silent && state.data == null) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.importedPaymentsLoading,
          ),
        ),
      );
    }

    // رفع أي عمليات مستخرجة منتظرة محلياً قبل الجلب
    await _flushLocalQueue();
    await refreshListenerStatus();

    final Either<Failure, List<ImportedPayment>> result =
        await _getPendingUseCase.execute(null);
    if (isClosed) return;

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        if (state.data == null) {
          emit(
            state.copyWith(
              flowState: ErrorState(
                StateRendererType.fullScreenErrorState,
                failure.message,
                title: AppStrings.importedPaymentsLoadError,
              ),
            ),
          );
        }
      },
      (List<ImportedPayment> items) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: items.isEmpty
                ? const EmptyState(AppStrings.importedPaymentsEmpty)
                : const ContentState(),
            data: items,
          ),
        );
      },
    );
  }

  // ── حالة صلاحية الوصول للإشعارات ─────────────────────────────────────
  Future<void> refreshListenerStatus() async {
    if (isClosed) return;
    if (!getIt.isRegistered<PaymentCaptureService>()) return;
    final bool enabled = await getIt<PaymentCaptureService>()
        .isListenerEnabled();
    if (isClosed) return;
    emit(state.copyWith(listenerEnabled: enabled));
  }

  Future<void> openListenerSettings() async {
    if (!getIt.isRegistered<PaymentCaptureService>()) return;
    await getIt<PaymentCaptureService>().openListenerSettings();
  }

  Future<void> _flushLocalQueue() async {
    try {
      if (!getIt.isRegistered<PaymentCaptureService>()) return;
      await getIt<PaymentCaptureService>().flushLocalQueue();
    } catch (_) {}
  }

  // ── تأكيد التسجيل (بالربط المقترح لو موجود) ─────────────────────────
  Future<void> confirm(ImportedPayment item) async {
    await _removeFromInbox(
      item,
      () => _confirmUseCase.execute(
        ConfirmImportedPaymentParams(
          id: item.id,
          contactId: item.suggestedContactId,
          installmentId: item.suggestedInstallmentId,
        ),
      ),
      AppStrings.importedPaymentsConfirmFailed,
    );
  }

  // ── تجاهل العملية ────────────────────────────────────────────────────
  Future<void> ignore(ImportedPayment item) async {
    await _removeFromInbox(
      item,
      () => _ignoreUseCase.execute(item.id),
      AppStrings.importedPaymentsIgnoreFailed,
    );
  }

  Future<void> _removeFromInbox(
    ImportedPayment item,
    Future<Either<Failure, void>> Function() action,
    String failureTitle,
  ) async {
    final List<ImportedPayment>? currentList = state.data;
    if (currentList == null || state.processingIds.contains(item.id)) return;

    final int index = currentList.indexWhere(
      (ImportedPayment i) => i.id == item.id,
    );
    if (index == -1) return;
    final ImportedPayment removed = currentList[index];

    final List<ImportedPayment> optimisticList =
        List<ImportedPayment>.from(currentList)..removeAt(index);
    emit(
      state.copyWith(
        data: optimisticList,
        processingIds: <String>{...state.processingIds, item.id},
        flowState: optimisticList.isEmpty
            ? const EmptyState(AppStrings.importedPaymentsEmpty)
            : const ContentState(),
      ),
    );

    final Either<Failure, void> result = await action();
    if (isClosed) return;

    final Set<String> processing = <String>{...state.processingIds}
      ..remove(item.id);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        final List<ImportedPayment> revertedList =
            List<ImportedPayment>.from(state.data ?? optimisticList);
        final int insertAt = index <= revertedList.length
            ? index
            : revertedList.length;
        revertedList.insert(insertAt, removed);
        emit(
          state.copyWith(
            data: revertedList,
            processingIds: processing,
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: failureTitle,
            ),
          ),
        );
      },
      (void _) {
        if (isClosed) return;
        emit(state.copyWith(processingIds: processing));
      },
    );
  }
}
