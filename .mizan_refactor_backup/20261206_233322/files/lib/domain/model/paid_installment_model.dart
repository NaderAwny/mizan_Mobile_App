import 'package:freezed_annotation/freezed_annotation.dart';

part 'paid_installment_model.freezed.dart';

/// Domain model for a successfully paid installment
@freezed
abstract class PaidInstallmentModel with _$PaidInstallmentModel {
  const factory PaidInstallmentModel({
    @Default('') String id,
    @Default(0) int installmentNumber,
    @Default(0) num amount,
    @Default('') String dueDate,
    @Default(false) bool isPaid,
    @Default('') String paidAt,
    @Default('') String status, // "Paid"
  }) = _PaidInstallmentModel;
}
