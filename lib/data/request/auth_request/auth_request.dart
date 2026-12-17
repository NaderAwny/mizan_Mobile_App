import 'package:json_annotation/json_annotation.dart';

part 'auth_request.g.dart';

@JsonSerializable(includeIfNull: false)
class VerifyOtpRequest {
  final String email;
  final String code;

  const VerifyOtpRequest({required this.email, required this.code});

  factory VerifyOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$VerifyOtpRequestFromJson(json);

  Map<String, dynamic> toJson() => _$VerifyOtpRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class SelectUserTypeRequest {
  final String userType;
  final String? shopName;
  final String? address;

  const SelectUserTypeRequest({
    required this.userType,
    this.shopName,
    this.address,
  });

  factory SelectUserTypeRequest.fromJson(Map<String, dynamic> json) =>
      _$SelectUserTypeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SelectUserTypeRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class LogoutRequest {
  final String refreshToken;
  final String? deviceToken;

  const LogoutRequest({required this.refreshToken, this.deviceToken});

  factory LogoutRequest.fromJson(Map<String, dynamic> json) =>
      _$LogoutRequestFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutRequestToJson(this);
}
