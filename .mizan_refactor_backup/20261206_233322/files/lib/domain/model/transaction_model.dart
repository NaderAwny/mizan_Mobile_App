import 'package:freezed_annotation/freezed_annotation.dart';

part 'transaction_model.freezed.dart';

@freezed
abstract class Installment with _$Installment {
  const factory Installment({
    @Default('') String id,
    @Default(0) int installmentNumber,
    @Default(0) num amount,
    @Default('') String dueDate,
    @Default(false) bool isPaid,
    @Default('') String status,
  }) = _Installment;
}

@freezed
abstract class Transaction with _$Transaction {
  const factory Transaction({
    @Default('') String id,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String type,
    @Default(0) num amount,
    @Default('') String paymentMethod,
    @Default('') String transactionDate,
    @Default(false) bool isInstallment,
    @Default(<Installment>[]) List<Installment> installments,
    @Default('') String createdAt,
  }) = _Transaction;
}
