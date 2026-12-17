import 'package:json_annotation/json_annotation.dart';

part 'imported_payment_request.g.dart';

/// POST /api/imported-payments
/// الحقول المستخرجة على الجهاز فقط — نص الإشعار الخام لا يُرسل أبداً.
@JsonSerializable(includeIfNull: false)
class CreateImportedPaymentRequest {
  final String provider;
  final double amount;
  final String direction;
  final String? senderName;
  final String? senderPhone;
  final String? externalReference;
  final String occurredAt;
  final double? confidence;

  const CreateImportedPaymentRequest({
    required this.provider,
    required this.amount,
    required this.direction,
    this.senderName,
    this.senderPhone,
    this.externalReference,
    required this.occurredAt,
    this.confidence,
  });

  factory CreateImportedPaymentRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateImportedPaymentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$CreateImportedPaymentRequestToJson(this);
}

/// POST /api/imported-payments/{id}/confirm
@JsonSerializable(includeIfNull: false)
class ConfirmImportedPaymentRequest {
  final String? contactId;
  final String? installmentId;

  const ConfirmImportedPaymentRequest({this.contactId, this.installmentId});

  factory ConfirmImportedPaymentRequest.fromJson(Map<String, dynamic> json) =>
      _$ConfirmImportedPaymentRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ConfirmImportedPaymentRequestToJson(this);
}
