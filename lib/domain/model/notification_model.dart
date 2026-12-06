import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';

@freezed
abstract class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    @Default('') String id,
    @Default('')
    String type, // "InstallmentReminder" (only value in the API contract)
    @Default('') String title,
    @Default('') String message,
    @Default('') String transactionId, // "" when null
    @Default('') String installmentId, // "" when null
    @Default(false) bool isRead,
    @Default('') String createdAt, // ISO-8601 UTC
  }) = _NotificationModel;
}

@freezed
abstract class NotificationsPage with _$NotificationsPage {
  const factory NotificationsPage({
    @Default(<NotificationModel>[]) List<NotificationModel> items,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalCount,
    @Default(1) int totalPages,
    @Default(false) bool hasNextPage, // derived in mapper: page < totalPages
  }) = _NotificationsPage;
}

/// نتيجة PATCH /api/notifications/{id}/read
@freezed
abstract class NotificationReadStatus with _$NotificationReadStatus {
  const factory NotificationReadStatus({
    @Default('') String id,
    @Default(false) bool isRead,
  }) = _NotificationReadStatus;
}

/// نتيجة POST /api/notifications/run-reminders-scan
@freezed
abstract class RemindersScanResult with _$RemindersScanResult {
  const factory RemindersScanResult({
    @Default(0) int remindersProcessed,
    @Default('') String timestamp,
  }) = _RemindersScanResult;
}
