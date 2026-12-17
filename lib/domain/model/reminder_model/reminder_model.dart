import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_model.freezed.dart';

/// عنصر واحد في قائمة تذكيرات النهاردة
/// GET /api/reminders/queue/today
@freezed
abstract class ReminderQueueItem with _$ReminderQueueItem {
  const factory ReminderQueueItem({
    @Default('') String id,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String phoneNumber,
    @Default('') String installmentId,
    @Default(0) double amount,
    @Default('') String dueDate, // ISO-8601
    @Default(0) int daysOverdue, // 0 = مستحق النهاردة أو لسه جاي
    @Default('') String stage,
    @Default('') String messageText,
    @Default('') String whatsAppUrl,
    @Default('') String status, // Queued / Sent / Skipped ...
    @Default(false) bool whatsAppOptIn,
  }) = _ReminderQueueItem;
}

/// تقرير نتيجة ميزان
/// GET /api/reports/results?period=week|month
@freezed
abstract class ResultsReport with _$ResultsReport {
  const factory ResultsReport({
    @Default('month') String period,
    @Default(0) int remindersSent,
    @Default(0) int installmentsPaidAfterReminder,
    @Default(0) double collectedAfterReminder,
    @Default(0) int overdueCount,
    @Default(0) double overdueAmount,
  }) = _ResultsReport;
}

/// إعدادات إرسال التذكيرات
/// GET /api/reminders/settings
/// الوضع اليدوي المجاني هو الافتراضي، والتلقائي الرسمي اختياري
/// ومقفل لحد ما الباك إند يفعّله (whatsAppApiConfigured).
@freezed
abstract class ReminderSettings with _$ReminderSettings {
  const factory ReminderSettings({
    @Default('manual') String mode, // manual | automatic
    @Default(false) bool autoSendEnabled,
    @Default(false) bool whatsAppApiConfigured,
    @Default(true) bool requiresOptIn,
  }) = _ReminderSettings;

  const ReminderSettings._();

  /// التلقائي متاح فعلياً بس لو السيرفر مهيأ ومفعّل
  bool get isAutomaticAvailable => whatsAppApiConfigured && autoSendEnabled;
}

/// تقرير نتيجة ميزان الشهري
/// GET /api/reports/results/monthly?year=&month=
@freezed
abstract class MonthlyResultsReport with _$MonthlyResultsReport {
  const factory MonthlyResultsReport({
    @Default(0) int year,
    @Default(0) int month,
    @Default(0) int remindersSent,
    @Default(0) int installmentsPaidAfterReminder,
    @Default(0) double collectedAfterReminder,
    @Default(0) int overdueCount,
    @Default(0) double overdueAmount,
    double? suggestedFee,
  }) = _MonthlyResultsReport;

  const MonthlyResultsReport._();

  bool get isEmpty =>
      remindersSent == 0 &&
      installmentsPaidAfterReminder == 0 &&
      collectedAfterReminder == 0;
}
