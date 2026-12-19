import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/domain/use_case/transaction/delete_transaction_use_case.dart';
import 'package:mizan/domain/use_case/transaction/get_transaction_by_id_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/get_transaction_by_id_state.dart';

@injectable
class GetTransactionByIdCubit extends Cubit<GetTransactionByIdState> {
  final GetTransactionByIdUseCase _getTransactionByIdUseCase;
  final DeleteTransactionUseCase _deleteTransactionUseCase;
  final DataRefreshManager? _dataRefreshManager;

  GetTransactionByIdCubit(
    this._getTransactionByIdUseCase,
    this._deleteTransactionUseCase, [
    this._dataRefreshManager,
  ]) : super(const GetTransactionByIdState());

  Future<void> getTransactionById(String id) async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.txDetailsLoading,
        ),
      ),
    );

    final Either<Failure, TransactionbyidModel> result =
        await _getTransactionByIdUseCase.execute(id);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.txDetailsErrorTitle,
            ),
          ),
        );
      },
      (TransactionbyidModel transaction) {
        if (isClosed) return;
        emit(
          state.copyWith(data: transaction, flowState: const ContentState()),
        );
      },
    );
  }

  Future<bool> deleteTransaction() async {
    final TransactionbyidModel? transaction = state.data;
    if (transaction == null) return false;
    if (isClosed) return true;

    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.contactProfileCubitText4,
          message: AppStrings.getTransactionByIdCubitText1,
        ),
      ),
    );

    final Either<Failure, void> result = await _deleteTransactionUseCase
        .execute(transaction.id);

    return result.fold(
      (Failure failure) {
        if (isClosed) return false;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.contactProfileCubitText6,
            ),
          ),
        );
        return false;
      },
      (_) {
        _dataRefreshManager?.notifyTransactionAndInstallmentsChanged();
        if (isClosed) return true;
        emit(state.copyWith(isDeleted: true, flowState: const ContentState()));
        return true;
      },
    );
  }
}
