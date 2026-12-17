import 'package:json_annotation/json_annotation.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';

part 'imported_payments_responses.g.dart';

@JsonSerializable()
class ImportedPaymentData {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "provider")
  String? provider;
  @JsonKey(name: "amount")
  double? amount;
  @JsonKey(name: "direction")
  String? direction;
  @JsonKey(name: "senderName")
  String? senderName;
  @JsonKey(name: "senderPhone")
  String? senderPhone;
  @JsonKey(name: "externalReference")
  String? externalReference;
  @JsonKey(name: "occurredAt")
  String? occurredAt;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "confidence")
  double? confidence;
  @JsonKey(name: "suggestedContactId")
  String? suggestedContactId;
  @JsonKey(name: "suggestedContactName")
  String? suggestedContactName;
  @JsonKey(name: "suggestedInstallmentId")
  String? suggestedInstallmentId;
  @JsonKey(name: "suggestionReason")
  String? suggestionReason;

  ImportedPaymentData({
    this.id,
    this.provider,
    this.amount,
    this.direction,
    this.senderName,
    this.senderPhone,
    this.externalReference,
    this.occurredAt,
    this.status,
    this.confidence,
    this.suggestedContactId,
    this.suggestedContactName,
    this.suggestedInstallmentId,
    this.suggestionReason,
  });

  factory ImportedPaymentData.fromJson(Map<String, dynamic> json) =>
      _$ImportedPaymentDataFromJson(json);

  Map<String, dynamic> toJson() => _$ImportedPaymentDataToJson(this);
}

/// GET /api/imported-payments?status=pending — data: {items, totalCount}
@JsonSerializable()
class ImportedPaymentsData {
  @JsonKey(name: "items")
  List<ImportedPaymentData>? items;
  @JsonKey(name: "totalCount")
  int? totalCount;

  ImportedPaymentsData({this.items, this.totalCount});

  factory ImportedPaymentsData.fromJson(Map<String, dynamic> json) =>
      _$ImportedPaymentsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ImportedPaymentsDataToJson(this);
}

/// GET /api/imported-payments?status=pending
@JsonSerializable()
class ImportedPaymentsResponse extends BaseResponse {
  @JsonKey(name: "data")
  ImportedPaymentsData? data;

  ImportedPaymentsResponse({this.data, super.success, super.message});

  factory ImportedPaymentsResponse.fromJson(Map<String, dynamic> json) =>
      _$ImportedPaymentsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ImportedPaymentsResponseToJson(this);
}
