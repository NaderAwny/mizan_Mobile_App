import 'package:json_annotation/json_annotation.dart';

part 'assistant_request.g.dart';

String? _omitEmptyString(String? value) =>
    value == null || value.isEmpty ? null : value;

@JsonSerializable(includeIfNull: false)
class AssistantCommandRequest {
  @JsonKey(toJson: _omitEmptyString)
  final String? sessionId;
  final String text;

  const AssistantCommandRequest({this.sessionId, required this.text});

  factory AssistantCommandRequest.fromJson(Map<String, dynamic> json) =>
      _$AssistantCommandRequestFromJson(json);

  Map<String, dynamic> toJson() => _$AssistantCommandRequestToJson(this);
}
