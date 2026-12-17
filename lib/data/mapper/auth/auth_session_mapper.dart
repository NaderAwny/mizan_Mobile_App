import 'package:mizan/app/utils/constants.dart';
import 'package:mizan/app/utils/extensions.dart';
import 'package:mizan/data/response/auth_session_responses/auth_session_responses.dart';
import 'package:mizan/domain/model/auth_session_model/auth_session_model.dart';

extension AuthSessionResponseMapper on AuthSessionData {
  AuthSession toDomain() => AuthSession(
    token: token?.orEmpty() ?? Constants.empty,
    refreshToken: refreshToken?.orEmpty() ?? Constants.empty,
    expiresInSeconds: expiresInSeconds?.orZero() ?? Constants.zero,
    isNewUser: isNewUser?.orFalse() ?? Constants.isFalse,
    userId: userId?.orEmpty() ?? Constants.empty,
    firstName: firstName?.orEmpty() ?? Constants.empty,
    lastName: lastName?.orEmpty() ?? Constants.empty,
    email: email?.orEmpty() ?? Constants.empty,
    userType: userType?.orEmpty() ?? Constants.empty,
    shopName: shopName?.orEmpty() ?? Constants.empty,
  );
}
