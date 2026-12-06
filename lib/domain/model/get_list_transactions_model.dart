import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_list_transactions_model.freezed.dart';

@freezed
abstract class GetListTransactionsModel with _$GetListTransactionsModel {
  const factory GetListTransactionsModel({
    @Default('') String id,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String type,
    @Default(0) num amount,
    @Default('') String paymentMethod,
    @Default('') String transactionDate,
    @Default(false) bool isInstallment,
    @Default('') String createdAt,
  }) = _GetListTransactionsModel;
}

@freezed
abstract class GetListTransactionsPage with _$GetListTransactionsPage {
  const GetListTransactionsPage._();

  const factory GetListTransactionsPage({
    @Default(<GetListTransactionsModel>[]) List<GetListTransactionsModel> items,
    @Default(0) int totalCount,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(1) int totalPages,
  }) = _GetListTransactionsPage;

  bool get hasNextPage => page < totalPages;
}
