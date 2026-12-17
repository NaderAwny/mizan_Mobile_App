import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_model.freezed.dart';

@freezed
abstract class Contact with _$Contact {
  const factory Contact({
    @Default('') String id,
    @Default('') String name,
    @Default('') String phoneNumber,
    @Default('') String notes,
    @Default(false) bool isVip,
    @Default('') String contactEmail,
    @Default(false) bool whatsAppOptIn,
    @Default('') String whatsAppOptInAt,
    @Default('') String createdAt,
    @Default('') String updatedAt,
  }) = _Contact;
}

@freezed
abstract class ContactsPage with _$ContactsPage {
  const factory ContactsPage({
    @Default(<Contact>[]) List<Contact> items,
    @Default(0) int totalCount,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(1) int totalPages,
  }) = _ContactsPage;
}

@freezed
abstract class ContactProfile with _$ContactProfile {
  const factory ContactProfile({
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String phoneNumber,
    @Default('') String notes,
    @Default('') String contactEmail,
    @Default(false) bool isVip,
    @Default(false) bool whatsAppOptIn,
    @Default('') String whatsAppOptInAt,
    @Default(0) int totalTransactions,
    @Default(0) num totalAmount,
    @Default(<ContactTransaction>[]) List<ContactTransaction> transactions,
  }) = _ContactProfile;
}

@freezed
abstract class ContactTransaction with _$ContactTransaction {
  const factory ContactTransaction({
    @Default('') String id,
    @Default('') String partyName,
    @Default('') String type,
    @Default(0) num amount,
    @Default('') String paymentMethod,
    @Default('') String transactionDate,
  }) = _ContactTransaction;
}
