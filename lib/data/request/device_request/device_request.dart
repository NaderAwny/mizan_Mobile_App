import 'package:json_annotation/json_annotation.dart';

part 'device_request.g.dart';

@JsonSerializable(includeIfNull: false)
class RegisterDeviceRequest {
  final String token;
  final String platform;
  final String? deviceId;

  const RegisterDeviceRequest({
    required this.token,
    this.platform = 'Android',
    this.deviceId,
  });

  factory RegisterDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$RegisterDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$RegisterDeviceRequestToJson(this);
}

@JsonSerializable(includeIfNull: false)
class UnregisterDeviceRequest {
  final String token;

  const UnregisterDeviceRequest({required this.token});

  factory UnregisterDeviceRequest.fromJson(Map<String, dynamic> json) =>
      _$UnregisterDeviceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$UnregisterDeviceRequestToJson(this);
}
