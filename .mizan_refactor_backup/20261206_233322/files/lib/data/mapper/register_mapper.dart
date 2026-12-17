import 'package:mizan/app/constants.dart';
import 'package:mizan/app/extensions.dart';
import 'package:mizan/data/response/register_responses/register_responses.dart';
import 'package:mizan/domain/model/register_model.dart';

extension RegisterResponseMapper on RegisterDataResponse {
  RegisterModel toDomain() {
    return RegisterModel(
      otpSent: registerResponse?.otpSent?.orFalse() ?? Constants.isFalse,
      expiresInSeconds:
          registerResponse?.expiresInSeconds?.orZero() ?? Constants.zero,
      message: registerResponse?.message?.orEmpty() ?? Constants.empty,
    );
  }
}
