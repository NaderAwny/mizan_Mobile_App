import 'package:mizan/app/utils/extensions.dart';
import 'package:mizan/data/response/reminders_responses/reminders_responses.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';

extension ReminderQueueItemMapper on ReminderQueueItemData? {
  ReminderQueueItem toDomain() {
    return ReminderQueueItem(
      id: this?.id.orEmpty() ?? '',
      contactId: this?.contactId.orEmpty() ?? '',
      contactName: this?.contactName.orEmpty() ?? '',
      phoneNumber: this?.phoneNumber.orEmpty() ?? '',
      installmentId: this?.installmentId.orEmpty() ?? '',
      amount: this?.amount.orZeroNum().toDouble() ?? 0,
      dueDate: this?.dueDate.orEmpty() ?? '',
      daysOverdue: this?.daysOverdue.orZero() ?? 0,
      stage: this?.stage.orEmpty() ?? '',
      messageText: this?.messageText.orEmpty() ?? '',
      whatsAppUrl: this?.whatsAppUrl.orEmpty() ?? '',
      status: this?.status.orEmpty() ?? '',
      whatsAppOptIn: this?.whatsAppOptIn.orFalse() ?? false,
    );
  }
}

extension RemindersQueueMapper on RemindersQueueData? {
  List<ReminderQueueItem> toDomain() {
    return (this?.items?.map((ReminderQueueItemData i) => i.toDomain()) ??
            const <ReminderQueueItem>[])
        .toList();
  }
}

extension ResultsReportMapper on ResultsReportData? {
  ResultsReport toDomain() {
    return ResultsReport(
      period: this?.period.orEmpty() ?? 'month',
      remindersSent: this?.remindersSent.orZero() ?? 0,
      installmentsPaidAfterReminder:
          this?.installmentsPaidAfterReminder.orZero() ?? 0,
      collectedAfterReminder:
          this?.collectedAfterReminder.orZeroNum().toDouble() ?? 0,
      overdueCount: this?.overdueCount.orZero() ?? 0,
      overdueAmount: this?.overdueAmount.orZeroNum().toDouble() ?? 0,
    );
  }
}

extension ReminderSettingsMapper on ReminderSettingsData? {
  ReminderSettings toDomain() {
    final String rawMode =
        (this?.mode ?? this?.sendMode ?? 'manual').toLowerCase();
    return ReminderSettings(
      mode: rawMode.contains('auto') ? 'automatic' : 'manual',
      autoSendEnabled:
          this?.autoSendEnabled ?? this?.automaticEnabled ?? false,
      whatsAppApiConfigured:
          this?.whatsAppApiConfigured ??
          this?.isWhatsAppApiConfigured ??
          this?.serverConfigured ??
          false,
      requiresOptIn: this?.requiresOptIn ?? true,
    );
  }
}

extension MonthlyResultsReportMapper on MonthlyResultsReportData? {
  MonthlyResultsReport toDomain({int fallbackYear = 0, int fallbackMonth = 0}) {
    return MonthlyResultsReport(
      year: this?.year ?? fallbackYear,
      month: this?.month ?? fallbackMonth,
      remindersSent: this?.remindersSent.orZero() ?? 0,
      installmentsPaidAfterReminder:
          this?.installmentsPaidAfterReminder.orZero() ?? 0,
      collectedAfterReminder:
          this?.collectedAfterReminder.orZeroNum().toDouble() ?? 0,
      overdueCount: this?.overdueCount.orZero() ?? 0,
      overdueAmount: this?.overdueAmount.orZeroNum().toDouble() ?? 0,
      suggestedFee:
          this?.suggestedFee ?? this?.proposedFee ?? this?.estimatedFee,
    );
  }
}
