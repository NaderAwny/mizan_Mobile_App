import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_session_model.freezed.dart';

@freezed
abstract class AuthSession with _$AuthSession {
  const factory AuthSession({
    @Default('') String token,
    @Default('') String refreshToken,
    @Default(0) int expiresInSeconds,
    @Default(false) bool isNewUser,
    @Default('') String userId,
    @Default('') String firstName,
    @Default('') String lastName,
    @Default('') String email,
    @Default('') String userType, // "customer" | "shop_owner"
    @Default('') String shopName,
  }) = _AuthSession;
}
