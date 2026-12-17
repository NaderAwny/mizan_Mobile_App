import 'package:json_annotation/json_annotation.dart';

part 'reminder_request.g.dart';

/// POST /api/reminders/{id}/skip
@JsonSerializable(includeIfNull: false)
class SkipReminderRequest {
  final String? reason;

  const SkipReminderRequest({this.reason});

  factory SkipReminderRequest.fromJson(Map<String, dynamic> json) =>
      _$SkipReminderRequestFromJson(json);

  Map<String, dynamic> toJson() => _$SkipReminderRequestToJson(this);
}
