import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/domain/use_case/installment/pay_installment_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class PayInstallmentCubit extends Cubit<PayInstallmentState> {
  final PayInstallmentUseCase _payInstallmentUseCase;
  final DataRefreshManager? _dataRefreshManager;

  PayInstallmentCubit(this._payInstallmentUseCase, [this._dataRefreshManager])
    : super(const PayInstallmentState(flowState: ContentState()));

  Future<void> pay(String installmentId) async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          message: AppStrings.payInstallmentCubitText1,
        ),
        isSuccess: false,
      ),
    );

    final Either<Failure, TransactionbyidModel> result =
        await _payInstallmentUseCase.execute(installmentId);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.payInstallmentCubitText2,
            ),
            isSuccess: false,
          ),
        );
      },
      (TransactionbyidModel transactionModel) {
        _dataRefreshManager?.notifyTransactionAndInstallmentsChanged();
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: const ContentState(),
            isSuccess: true,
            updatedTransaction: transactionModel,
          ),
        );
      },
    );
  }
}
