import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/request/transaction_request/transaction_request.dart';
import 'package:mizan/domain/model/transaction_model/transaction_model.dart';
import 'package:mizan/domain/use_case/transaction/create_transaction_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/transactions/transaction_form_cubit/transaction_form_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class TransactionFormCubit extends Cubit<TransactionFormState> {
  final CreateTransactionUseCase _createTransactionUseCase;
  final DataRefreshManager? _dataRefreshManager;

  TransactionFormCubit(
    this._createTransactionUseCase, [
    this._dataRefreshManager,
  ]) : super(const TransactionFormState());

  /// نقطة تحقق واحدة موحّدة بدل تكرار عدة ErrorState متتالية.
  /// بترجع أول رسالة خطأ لو فيه، أو null لو البيانات سليمة.
  String? _validate({
    required String? contactId,
    required String? partyName,
    required num amount,
    required bool isInstallment,
    required String? installmentPlanMode,
    required int? installmentCount,
    required List<CustomInstallmentItem>? customInstallments,
  }) {
    if ((contactId == null || contactId.isEmpty) &&
        (partyName == null || partyName.trim().isEmpty)) {
      return AppStrings.transactionFormCubitText1;
    }
    if (amount <= 0) {
      return AppStrings.amountRequired;
    }
    if (isInstallment && installmentPlanMode == "Automatic") {
      if (installmentCount == null || installmentCount <= 0) {
        return AppStrings.transactionFormCubitText2;
      }
    }
    if (isInstallment && installmentPlanMode == "Custom") {
      if (customInstallments == null || customInstallments.isEmpty) {
        return AppStrings.transactionFormCubitText3;
      }
      final num sum = customInstallments.fold<num>(
        0,
        (num p, CustomInstallmentItem e) => p + e.amount,
      );
      if (sum != amount) {
        return "مجموع الأقساط المخصصة ($sum) لا يساوي المبلغ الإجمالي ($amount)";
      }
    }
    return null;
  }

  Future<void> submit(CreateTransactionRequest request) async {
    final String? validationError = _validate(
      contactId: request.contactId,
      partyName: request.partyName,
      amount: request.amount,
      isInstallment: request.isInstallment,
      installmentPlanMode: request.installmentPlanMode,
      installmentCount: request.installmentCount,
      customInstallments: request.customInstallments,
    );

    if (validationError != null) {
      if (state.flowState is ErrorState) {
        emit(state.copyWith(flowState: const ContentState()));
      }
      emit(
        state.copyWith(
          flowState: ErrorState(
            StateRendererType.popupErrorState,
            validationError,
            title: AppStrings.transactionFormCubitText4,
          ),
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          message: AppStrings.transactionFormCubitText5,
        ),
      ),
    );

    final Either<Failure, Transaction> result = await _createTransactionUseCase
        .execute(request);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.transactionFormCubitText4,
            ),
          ),
        );
      },
      (Transaction transaction) {
        _dataRefreshManager?.notifyTransactionAndInstallmentsChanged();
        if (isClosed) return;
        emit(
          state.copyWith(
            savedTransaction: transaction,
            isActionSuccess: true,
            flowState: const ContentState(),
          ),
        );
      },
    );
  }

  void setSelectedContact({
    String? contactId,
    String? partyName,
    bool isVip = false,
  }) {
    emit(
      state.copyWith(
        selectedContactId: contactId,
        selectedPartyName: partyName,
        isPartyVip: isVip,
      ),
    );
  }

  void setTransactionDate(DateTime date) {
    emit(state.copyWith(transactionDate: date));
  }

  void setIsCash(bool isCash) {
    emit(state.copyWith(isCash: isCash));
  }

  void setIsInstallment(bool isInstallment) {
    emit(state.copyWith(isInstallment: isInstallment));
  }

  void setInstallmentPlanMode(String mode) {
    emit(state.copyWith(installmentPlanMode: mode));
  }

  void setInstallmentCount(int count) {
    emit(state.copyWith(installmentCount: count));
  }

  void setFrequency(String frequency) {
    emit(state.copyWith(frequency: frequency));
  }

  void setFirstInstallmentDate(DateTime date) {
    emit(state.copyWith(firstInstallmentDate: date));
  }
}
