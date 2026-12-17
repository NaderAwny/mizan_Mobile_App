import 'package:freezed_annotation/freezed_annotation.dart';

part 'statistics_model.freezed.dart';

@freezed
abstract class TransactionStatisticsModel with _$TransactionStatisticsModel {
  const factory TransactionStatisticsModel({
    @Default('') String id,
    @Default('') String shopId,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String partyName,
    @Default('') String operationType,
    @Default(0) num amount,
    @Default('') String paymentMethod,
    @Default('') String operationDate,
    @Default('') String createdAt,
  }) = _TransactionStatisticsModel;
}

@freezed
abstract class StatisticsPageModel with _$StatisticsPageModel {
  const StatisticsPageModel._();

  const factory StatisticsPageModel({
    @Default('') String date,
    @Default(0) num totalSales,
    @Default(0) num totalPurchases,
    @Default(0) int operationsCount,
    @Default(<TransactionStatisticsModel>[])
    List<TransactionStatisticsModel> transactions,
  }) = _StatisticsPageModel;

  num get balance => totalSales - totalPurchases;
}
