// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterDeviceRequest _$RegisterDeviceRequestFromJson(
  Map<String, dynamic> json,
) => RegisterDeviceRequest(
  token: json['token'] as String,
  platform: json['platform'] as String? ?? 'Android',
  deviceId: json['deviceId'] as String?,
);

Map<String, dynamic> _$RegisterDeviceRequestToJson(
  RegisterDeviceRequest instance,
) => <String, dynamic>{
  'token': instance.token,
  'platform': instance.platform,
  'deviceId': ?instance.deviceId,
};

UnregisterDeviceRequest _$UnregisterDeviceRequestFromJson(
  Map<String, dynamic> json,
) => UnregisterDeviceRequest(token: json['token'] as String);

Map<String, dynamic> _$UnregisterDeviceRequestToJson(
  UnregisterDeviceRequest instance,
) => <String, dynamic>{'token': instance.token};
