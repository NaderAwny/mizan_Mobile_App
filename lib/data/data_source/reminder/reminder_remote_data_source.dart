import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/app_api.dart';
import 'package:mizan/data/request/reminder_request/reminder_request.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/reminders_responses/reminders_responses.dart';

abstract class ReminderRemoteDataSource {
  /// GET /api/reminders/queue/today
  Future<RemindersQueueResponse> getTodayQueue();

  /// POST /api/reminders/{id}/mark-sent
  Future<BaseResponse> markReminderSent(String id);

  /// POST /api/reminders/{id}/skip
  Future<BaseResponse> skipReminder(String id, SkipReminderRequest request);

  /// GET /api/reports/results?period=week|month
  Future<ResultsReportResponse> getResultsReport(String period);

  /// GET /api/reminders/settings
  Future<ReminderSettingsResponse> getReminderSettings();

  /// GET /api/reports/results/monthly?year=&month=
  Future<MonthlyResultsReportResponse> getMonthlyResultsReport(
    int year,
    int month,
  );
}

@LazySingleton(as: ReminderRemoteDataSource)
class ReminderRemoteDataSourceImpl implements ReminderRemoteDataSource {
  final AppServiceClient _appServiceClient;

  ReminderRemoteDataSourceImpl(this._appServiceClient);

  @override
  Future<RemindersQueueResponse> getTodayQueue() {
    return _appServiceClient.getTodayRemindersQueue();
  }

  @override
  Future<BaseResponse> markReminderSent(String id) {
    return _appServiceClient.markReminderSent(id);
  }

  @override
  Future<BaseResponse> skipReminder(String id, SkipReminderRequest request) {
    // الباك إند بيطلب body دايماً — من غير سبب بيتبعت {} مش body فاضي
    final Map<String, dynamic> body = <String, dynamic>{...request.toJson()};
    return _appServiceClient.skipReminder(id, body);
  }

  @override
  Future<ResultsReportResponse> getResultsReport(String period) {
    return _appServiceClient.getResultsReport(period);
  }

  @override
  Future<ReminderSettingsResponse> getReminderSettings() {
    return _appServiceClient.getReminderSettings();
  }

  @override
  Future<MonthlyResultsReportResponse> getMonthlyResultsReport(
    int year,
    int month,
  ) {
    return _appServiceClient.getMonthlyResultsReport(year, month);
  }
}
