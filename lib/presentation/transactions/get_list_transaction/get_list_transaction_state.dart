import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/get_list_transactions_model/get_list_transactions_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'get_list_transaction_state.freezed.dart';

@freezed
abstract class GetListTransactionState with _$GetListTransactionState {
  const factory GetListTransactionState({
    FlowState? flowState,
    List<GetListTransactionsModel>? data,
    @Default(1) int currentPage,
    @Default(false) bool isLoadingMore,
    @Default(true) bool hasMore,
    @Default('') String searchQuery,
    String? contactId,
    String? type,
    String? dateFrom,
    String? dateTo,
    @Default(0) int selectedFilterIndex,
    @Default(<Object>[]) List<Object> groupedRows,
  }) = _GetListTransactionState;
}
