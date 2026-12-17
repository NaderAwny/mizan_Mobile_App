import 'package:json_annotation/json_annotation.dart';

part 'send_otp.g.dart';

@JsonSerializable(includeIfNull: false)
class SendOtpRequest {
  final String email;

  SendOtpRequest({required this.email});

  factory SendOtpRequest.fromJson(Map<String, dynamic> json) =>
      _$SendOtpRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SendOtpRequestToJson(this);
}
