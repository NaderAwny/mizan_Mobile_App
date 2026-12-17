import 'package:freezed_annotation/freezed_annotation.dart';

part 'imported_payment_model.freezed.dart';

/// عملية واردة ملتقطة من إشعار محفظة/بنك، في انتظار تأكيد صاحب المحل.
/// GET /api/imported-payments?status=pending
@freezed
abstract class ImportedPayment with _$ImportedPayment {
  const factory ImportedPayment({
    @Default('') String id,
    @Default('') String provider, // VodafoneCash / InstaPay / Bank ...
    @Default(0) double amount,
    @Default('') String direction, // Incoming / Outgoing
    String? senderName,
    String? senderPhone,
    String? externalReference,
    @Default('') String occurredAt, // ISO-8601
    @Default('') String status, // Pending / Confirmed / Ignored
    double? confidence,
    String? suggestedContactId,
    String? suggestedContactName,
    String? suggestedInstallmentId,
    String? suggestionReason,
  }) = _ImportedPayment;
}
