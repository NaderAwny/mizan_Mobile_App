// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assistant_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssistantCommandRequest _$AssistantCommandRequestFromJson(
  Map<String, dynamic> json,
) => AssistantCommandRequest(
  sessionId: json['sessionId'] as String?,
  text: json['text'] as String,
);

Map<String, dynamic> _$AssistantCommandRequestToJson(
  AssistantCommandRequest instance,
) => <String, dynamic>{
  'sessionId': ?_omitEmptyString(instance.sessionId),
  'text': instance.text,
};
