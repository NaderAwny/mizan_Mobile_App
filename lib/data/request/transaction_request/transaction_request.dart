import 'package:json_annotation/json_annotation.dart';

part 'transaction_request.g.dart';

@JsonSerializable(includeIfNull: false)
class CustomInstallmentItem {
  final num amount;
  final String dueDate; // ISO-8601

  CustomInstallmentItem({required this.amount, required this.dueDate});

  factory CustomInstallmentItem.fromJson(Map<String, dynamic> json) =>
      _$CustomInstallmentItemFromJson(json);

  Map<String, dynamic> toJson() => _$CustomInstallmentItemToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CreateTransactionRequest {
  final String? contactId;
  final String? partyName;
  final String type; // "Sale" | "Purchase"
  final num amount;
  final String paymentMethod; // "Cash" | "Installments"
  final String transactionDate; // ISO-8601
  final String? noteText;

  final bool isInstallment;
  final String? installmentPlanMode; // "Automatic" | "Custom" | null

  // Automatic only
  final int? installmentCount;
  final String? frequency; // "Weekly" | "Monthly" | "Yearly"
  final String? firstInstallmentDate;

  // Custom only
  final List<CustomInstallmentItem>? customInstallments;

  CreateTransactionRequest({
    this.contactId,
    this.partyName,
    required this.type,
    required this.amount,
    required this.paymentMethod,
    required this.transactionDate,
    this.noteText,
    this.isInstallment = false,
    this.installmentPlanMode,
    this.installmentCount,
    this.frequency,
    this.firstInstallmentDate,
    this.customInstallments,
  });

  factory CreateTransactionRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateTransactionRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateTransactionRequestToJson(this);
}
