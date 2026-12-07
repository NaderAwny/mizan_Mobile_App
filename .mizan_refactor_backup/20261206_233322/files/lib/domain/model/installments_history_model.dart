import 'package:freezed_annotation/freezed_annotation.dart';

part 'installments_history_model.freezed.dart';

@freezed
abstract class InstallmentHistoryItemModel with _$InstallmentHistoryItemModel {
  const factory InstallmentHistoryItemModel({
    @Default('') String installmentId,
    @Default('') String transactionId,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String phoneNumber,
    @Default(0) num amount,
    @Default('') String dueDate,
    @Default(false) bool isPaid,
    @Default('') String paidAt, // "" when null
    @Default('') String status, // "Paid" | "Overdue" | "DueToday" | "Upcoming"
    @Default(0) int daysOverdue,
  }) = _InstallmentHistoryItemModel;
}

@freezed
abstract class InstallmentsHistoryPage with _$InstallmentsHistoryPage {
  const factory InstallmentsHistoryPage({
    @Default(<InstallmentHistoryItemModel>[])
    List<InstallmentHistoryItemModel> items,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalCount,
    @Default(1) int totalPages,
    @Default(false) bool hasPreviousPage,
    @Default(false) bool hasNextPage,
  }) = _InstallmentsHistoryPage;
}
