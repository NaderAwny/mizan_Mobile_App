import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_model.freezed.dart';

@freezed
abstract class RegisterModel with _$RegisterModel {
  const factory RegisterModel({
    @Default(false) bool otpSent,
    @Default(0) int expiresInSeconds,
    @Default('') String message,
  }) = _RegisterModel;
}
