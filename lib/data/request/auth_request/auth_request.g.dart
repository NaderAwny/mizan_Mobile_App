// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyOtpRequest _$VerifyOtpRequestFromJson(Map<String, dynamic> json) =>
    VerifyOtpRequest(
      email: json['email'] as String,
      code: json['code'] as String,
    );

Map<String, dynamic> _$VerifyOtpRequestToJson(VerifyOtpRequest instance) =>
    <String, dynamic>{'email': instance.email, 'code': instance.code};

SelectUserTypeRequest _$SelectUserTypeRequestFromJson(
  Map<String, dynamic> json,
) => SelectUserTypeRequest(
  userType: json['userType'] as String,
  shopName: json['shopName'] as String?,
  address: json['address'] as String?,
);

Map<String, dynamic> _$SelectUserTypeRequestToJson(
  SelectUserTypeRequest instance,
) => <String, dynamic>{
  'userType': instance.userType,
  'shopName': ?instance.shopName,
  'address': ?instance.address,
};

LogoutRequest _$LogoutRequestFromJson(Map<String, dynamic> json) =>
    LogoutRequest(
      refreshToken: json['refreshToken'] as String,
      deviceToken: json['deviceToken'] as String?,
    );

Map<String, dynamic> _$LogoutRequestToJson(LogoutRequest instance) =>
    <String, dynamic>{
      'refreshToken': instance.refreshToken,
      'deviceToken': ?instance.deviceToken,
    };
