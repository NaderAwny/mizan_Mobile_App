// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomInstallmentItem _$CustomInstallmentItemFromJson(
  Map<String, dynamic> json,
) => CustomInstallmentItem(
  amount: json['amount'] as num,
  dueDate: json['dueDate'] as String,
);

Map<String, dynamic> _$CustomInstallmentItemToJson(
  CustomInstallmentItem instance,
) => <String, dynamic>{'amount': instance.amount, 'dueDate': instance.dueDate};

CreateTransactionRequest _$CreateTransactionRequestFromJson(
  Map<String, dynamic> json,
) => CreateTransactionRequest(
  contactId: json['contactId'] as String?,
  partyName: json['partyName'] as String?,
  type: json['type'] as String,
  amount: json['amount'] as num,
  paymentMethod: json['paymentMethod'] as String,
  transactionDate: json['transactionDate'] as String,
  noteText: json['noteText'] as String?,
  isInstallment: json['isInstallment'] as bool? ?? false,
  installmentPlanMode: json['installmentPlanMode'] as String?,
  installmentCount: (json['installmentCount'] as num?)?.toInt(),
  frequency: json['frequency'] as String?,
  firstInstallmentDate: json['firstInstallmentDate'] as String?,
  customInstallments: (json['customInstallments'] as List<dynamic>?)
      ?.map((e) => CustomInstallmentItem.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$CreateTransactionRequestToJson(
  CreateTransactionRequest instance,
) => <String, dynamic>{
  'contactId': ?instance.contactId,
  'partyName': ?instance.partyName,
  'type': instance.type,
  'amount': instance.amount,
  'paymentMethod': instance.paymentMethod,
  'transactionDate': instance.transactionDate,
  'noteText': ?instance.noteText,
  'isInstallment': instance.isInstallment,
  'installmentPlanMode': ?instance.installmentPlanMode,
  'installmentCount': ?instance.installmentCount,
  'frequency': ?instance.frequency,
  'firstInstallmentDate': ?instance.firstInstallmentDate,
  'customInstallments': ?instance.customInstallments,
};
