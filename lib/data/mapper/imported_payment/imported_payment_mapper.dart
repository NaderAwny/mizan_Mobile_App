import 'package:mizan/app/utils/extensions.dart';
import 'package:mizan/data/response/imported_payments_responses/imported_payments_responses.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';

extension ImportedPaymentMapper on ImportedPaymentData? {
  ImportedPayment toDomain() {
    return ImportedPayment(
      id: this?.id.orEmpty() ?? '',
      provider: this?.provider.orEmpty() ?? '',
      amount: this?.amount.orZeroNum().toDouble() ?? 0,
      direction: this?.direction.orEmpty() ?? '',
      senderName: this?.senderName,
      senderPhone: this?.senderPhone,
      externalReference: this?.externalReference,
      occurredAt: this?.occurredAt.orEmpty() ?? '',
      status: this?.status.orEmpty() ?? '',
      confidence: this?.confidence,
      suggestedContactId: this?.suggestedContactId,
      suggestedContactName: this?.suggestedContactName,
      suggestedInstallmentId: this?.suggestedInstallmentId,
      suggestionReason: this?.suggestionReason,
    );
  }
}

extension ImportedPaymentsMapper on ImportedPaymentsData? {
  List<ImportedPayment> toDomain() {
    return (this?.items?.map((ImportedPaymentData i) => i.toDomain()) ??
            const <ImportedPayment>[])
        .toList();
  }
}
