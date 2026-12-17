import 'package:json_annotation/json_annotation.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';

part 'reminders_responses.g.dart';

@JsonSerializable()
class ReminderQueueItemData {
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "contactId")
  String? contactId;
  @JsonKey(name: "contactName")
  String? contactName;
  @JsonKey(name: "phoneNumber")
  String? phoneNumber;
  @JsonKey(name: "installmentId")
  String? installmentId;
  @JsonKey(name: "amount")
  double? amount;
  @JsonKey(name: "dueDate")
  String? dueDate;
  @JsonKey(name: "daysOverdue")
  int? daysOverdue;
  @JsonKey(name: "stage")
  String? stage;
  @JsonKey(name: "messageText")
  String? messageText;
  @JsonKey(name: "whatsAppUrl")
  String? whatsAppUrl;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "whatsAppOptIn")
  bool? whatsAppOptIn;

  ReminderQueueItemData({
    this.id,
    this.contactId,
    this.contactName,
    this.phoneNumber,
    this.installmentId,
    this.amount,
    this.dueDate,
    this.daysOverdue,
    this.stage,
    this.messageText,
    this.whatsAppUrl,
    this.status,
    this.whatsAppOptIn,
  });

  factory ReminderQueueItemData.fromJson(Map<String, dynamic> json) =>
      _$ReminderQueueItemDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReminderQueueItemDataToJson(this);
}

/// GET /api/reminders/queue/today — data: {items, totalCount, date}
@JsonSerializable()
class RemindersQueueData {
  @JsonKey(name: "items")
  List<ReminderQueueItemData>? items;
  @JsonKey(name: "totalCount")
  int? totalCount;
  @JsonKey(name: "date")
  String? date;

  RemindersQueueData({this.items, this.totalCount, this.date});

  factory RemindersQueueData.fromJson(Map<String, dynamic> json) =>
      _$RemindersQueueDataFromJson(json);

  Map<String, dynamic> toJson() => _$RemindersQueueDataToJson(this);
}

/// GET /api/reminders/queue/today
@JsonSerializable()
class RemindersQueueResponse extends BaseResponse {
  @JsonKey(name: "data")
  RemindersQueueData? data;

  RemindersQueueResponse({this.data, super.success, super.message});

  factory RemindersQueueResponse.fromJson(Map<String, dynamic> json) =>
      _$RemindersQueueResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$RemindersQueueResponseToJson(this);
}

@JsonSerializable()
class ResultsReportData {
  @JsonKey(name: "period")
  String? period;
  @JsonKey(name: "remindersSent")
  int? remindersSent;
  @JsonKey(name: "installmentsPaidAfterReminder")
  int? installmentsPaidAfterReminder;
  @JsonKey(name: "collectedAfterReminder")
  double? collectedAfterReminder;
  @JsonKey(name: "overdueCount")
  int? overdueCount;
  @JsonKey(name: "overdueAmount")
  double? overdueAmount;

  ResultsReportData({
    this.period,
    this.remindersSent,
    this.installmentsPaidAfterReminder,
    this.collectedAfterReminder,
    this.overdueCount,
    this.overdueAmount,
  });

  factory ResultsReportData.fromJson(Map<String, dynamic> json) =>
      _$ResultsReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$ResultsReportDataToJson(this);
}

/// GET /api/reports/results?period=week|month
@JsonSerializable()
class ResultsReportResponse extends BaseResponse {
  @JsonKey(name: "data")
  ResultsReportData? data;

  ResultsReportResponse({this.data, super.success, super.message});

  factory ResultsReportResponse.fromJson(Map<String, dynamic> json) =>
      _$ResultsReportResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ResultsReportResponseToJson(this);
}

/// GET /api/reminders/settings
/// أسماء بديلة مقبولة عشان العقد لسه بيتثبت مع الباك إند.
@JsonSerializable()
class ReminderSettingsData {
  @JsonKey(name: "mode")
  String? mode;
  @JsonKey(name: "sendMode")
  String? sendMode;
  @JsonKey(name: "autoSendEnabled")
  bool? autoSendEnabled;
  @JsonKey(name: "automaticEnabled")
  bool? automaticEnabled;
  @JsonKey(name: "whatsAppApiConfigured")
  bool? whatsAppApiConfigured;
  @JsonKey(name: "isWhatsAppApiConfigured")
  bool? isWhatsAppApiConfigured;
  @JsonKey(name: "serverConfigured")
  bool? serverConfigured;
  @JsonKey(name: "requiresOptIn")
  bool? requiresOptIn;

  ReminderSettingsData({
    this.mode,
    this.sendMode,
    this.autoSendEnabled,
    this.automaticEnabled,
    this.whatsAppApiConfigured,
    this.isWhatsAppApiConfigured,
    this.serverConfigured,
    this.requiresOptIn,
  });

  factory ReminderSettingsData.fromJson(Map<String, dynamic> json) =>
      _$ReminderSettingsDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReminderSettingsDataToJson(this);
}

@JsonSerializable()
class ReminderSettingsResponse extends BaseResponse {
  @JsonKey(name: "data")
  ReminderSettingsData? data;

  ReminderSettingsResponse({this.data, super.success, super.message});

  factory ReminderSettingsResponse.fromJson(Map<String, dynamic> json) =>
      _$ReminderSettingsResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ReminderSettingsResponseToJson(this);
}

/// GET /api/reports/results/monthly?year=&month=
@JsonSerializable()
class MonthlyResultsReportData {
  @JsonKey(name: "year")
  int? year;
  @JsonKey(name: "month")
  int? month;
  @JsonKey(name: "remindersSent")
  int? remindersSent;
  @JsonKey(name: "installmentsPaidAfterReminder")
  int? installmentsPaidAfterReminder;
  @JsonKey(name: "collectedAfterReminder")
  double? collectedAfterReminder;
  @JsonKey(name: "overdueCount")
  int? overdueCount;
  @JsonKey(name: "overdueAmount")
  double? overdueAmount;
  @JsonKey(name: "suggestedFee")
  double? suggestedFee;
  @JsonKey(name: "proposedFee")
  double? proposedFee;
  @JsonKey(name: "estimatedFee")
  double? estimatedFee;

  MonthlyResultsReportData({
    this.year,
    this.month,
    this.remindersSent,
    this.installmentsPaidAfterReminder,
    this.collectedAfterReminder,
    this.overdueCount,
    this.overdueAmount,
    this.suggestedFee,
    this.proposedFee,
    this.estimatedFee,
  });

  factory MonthlyResultsReportData.fromJson(Map<String, dynamic> json) =>
      _$MonthlyResultsReportDataFromJson(json);

  Map<String, dynamic> toJson() => _$MonthlyResultsReportDataToJson(this);
}

@JsonSerializable()
class MonthlyResultsReportResponse extends BaseResponse {
  @JsonKey(name: "data")
  MonthlyResultsReportData? data;

  MonthlyResultsReportResponse({this.data, super.success, super.message});

  factory MonthlyResultsReportResponse.fromJson(Map<String, dynamic> json) =>
      _$MonthlyResultsReportResponseFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MonthlyResultsReportResponseToJson(this);
}
