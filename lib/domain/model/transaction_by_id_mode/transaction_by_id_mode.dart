import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_by_id_mode.freezed.dart';

@freezed
abstract class InstallmentbyidModel with _$InstallmentbyidModel {
  const factory InstallmentbyidModel({
    @Default('') String id,
    int? installmentNumber,
    @Default(0) num amount,
    @Default('') String dueDate,
    @Default(false) bool isPaid,
    @Default('') String status, // "Pending" | "Paid" | "Overdue"
    @Default('') String paidAt, // "" when null
  }) = _InstallmentbyidModel;
}

@freezed
abstract class TransactionbyidModel with _$TransactionbyidModel {
  const TransactionbyidModel._();

  const factory TransactionbyidModel({
    @Default('') String id,
    @Default('') String shopId,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String partyName,
    @Default('') String type,
    @Default(0) num amount,
    @Default('') String paymentMethod,
    @Default('') String transactionDate,
    @Default(false) bool isInstallment,
    @Default('') String installmentPlanMode, // "Automatic" | "Custom" | ""
    @Default('') String noteType,
    @Default('') String noteText,
    @Default(false) bool hasVoiceNote,
    @Default(<InstallmentbyidModel>[]) List<InstallmentbyidModel> installments,
    @Default(0) num totalPaid,
    @Default(0) num totalRemaining,
    @Default(false) bool isActive,
    @Default('') String createdAt,
    @Default('') String updatedAt,
  }) = _TransactionbyidModel;

  String get effectivePartyName => contactName.isNotEmpty
      ? contactName
      : (partyName.isNotEmpty ? partyName : '—');

  double get progressRatio =>
      amount > 0 ? (totalPaid / amount).clamp(0.0, 1.0).toDouble() : 0.0;
}
