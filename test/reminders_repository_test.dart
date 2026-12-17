import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/data/data_source/reminder/reminder_remote_data_source.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/data/repository_impl/reminder/reminder_repository_impl.dart';
import 'package:mizan/data/request/reminder_request/reminder_request.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/reminders_responses/reminders_responses.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';

class FakeNetworkInfo implements NetworkInfo {
  bool connected = true;
  @override
  Future<bool> get isConnected => Future<bool>.value(connected);
}

class FakeReminderRemoteDataSource implements ReminderRemoteDataSource {
  bool shouldThrow = false;
  bool successResponse = true;
  String? lastSkippedId;
  String? lastSkipReason;
  bool autoConfigured = false;
  int? lastMonthlyYear;
  int? lastMonthlyMonth;

  @override
  Future<RemindersQueueResponse> getTodayQueue() async {
    if (shouldThrow) throw Exception('Network failed');
    return RemindersQueueResponse(
      success: successResponse,
      message: successResponse ? 'Success' : 'Failed',
      data: successResponse
          ? RemindersQueueData(
              totalCount: 1,
              date: '2026-12-17',
              items: <ReminderQueueItemData>[
                ReminderQueueItemData(
                  id: 'rem-1',
                  contactId: 'contact-1',
                  contactName: 'أحمد محمد',
                  phoneNumber: '01000000000',
                  installmentId: 'inst-1',
                  amount: 500,
                  dueDate: '2026-12-17T00:00:00Z',
                  daysOverdue: 3,
                  stage: 'Overdue3',
                  messageText: 'تذكير بقسط',
                  whatsAppUrl: 'https://wa.me/201000000000?text=hi',
                  status: 'Queued',
                  whatsAppOptIn: true,
                ),
              ],
            )
          : null,
    );
  }

  @override
  Future<BaseResponse> markReminderSent(String id) async {
    if (shouldThrow) throw Exception('Network failed');
    return BaseResponse(success: successResponse, message: 'ok');
  }

  @override
  Future<BaseResponse> skipReminder(
    String id,
    SkipReminderRequest request,
  ) async {
    if (shouldThrow) throw Exception('Network failed');
    lastSkippedId = id;
    lastSkipReason = request.reason;
    return BaseResponse(success: successResponse, message: 'ok');
  }

  @override
  Future<ResultsReportResponse> getResultsReport(String period) async {
    if (shouldThrow) throw Exception('Network failed');
    return ResultsReportResponse(
      success: successResponse,
      message: 'ok',
      data: ResultsReportData(
        period: period,
        remindersSent: 42,
        installmentsPaidAfterReminder: 10,
        collectedAfterReminder: 18300,
        overdueCount: 5,
        overdueAmount: 2500,
      ),
    );
  }

  @override
  Future<ReminderSettingsResponse> getReminderSettings() async {
    if (shouldThrow) throw Exception('Network failed');
    return ReminderSettingsResponse(
      success: successResponse,
      message: 'ok',
      data: ReminderSettingsData(
        mode: autoConfigured ? 'automatic' : 'manual',
        autoSendEnabled: autoConfigured,
        whatsAppApiConfigured: autoConfigured,
        requiresOptIn: true,
      ),
    );
  }

  @override
  Future<MonthlyResultsReportResponse> getMonthlyResultsReport(
    int year,
    int month,
  ) async {
    if (shouldThrow) throw Exception('Network failed');
    lastMonthlyYear = year;
    lastMonthlyMonth = month;
    return MonthlyResultsReportResponse(
      success: successResponse,
      message: 'ok',
      data: MonthlyResultsReportData(
        year: year,
        month: month,
        remindersSent: 42,
        installmentsPaidAfterReminder: 10,
        collectedAfterReminder: 18300,
        overdueCount: 5,
        overdueAmount: 2500,
        suggestedFee: 549,
      ),
    );
  }
}

void main() {
  late FakeNetworkInfo networkInfo;
  late FakeReminderRemoteDataSource dataSource;
  late ReminderRepositoryImpl repository;

  setUp(() {
    networkInfo = FakeNetworkInfo();
    dataSource = FakeReminderRemoteDataSource();
    repository = ReminderRepositoryImpl(dataSource, networkInfo);
  });

  group('getTodayQueue', () {
    test('returns mapped queue items on success', () async {
      final Either<Failure, List<ReminderQueueItem>> result = await repository
          .getTodayQueue();

      expect(result.isRight(), isTrue);
      final List<ReminderQueueItem> items = result.getOrElse(
        () => <ReminderQueueItem>[],
      );
      expect(items, hasLength(1));
      expect(items.first.contactName, 'أحمد محمد');
      expect(items.first.amount, 500);
      expect(items.first.daysOverdue, 3);
      expect(items.first.whatsAppOptIn, isTrue);
    });

    test('returns failure when API success is false', () async {
      dataSource.successResponse = false;
      final Either<Failure, List<ReminderQueueItem>> result = await repository
          .getTodayQueue();
      expect(result.isLeft(), isTrue);
    });

    test('returns failure when offline', () async {
      networkInfo.connected = false;
      final Either<Failure, List<ReminderQueueItem>> result = await repository
          .getTodayQueue();
      expect(result.isLeft(), isTrue);
    });
  });

  group('markReminderSent / skipReminder', () {
    test('mark sent succeeds', () async {
      final Either<Failure, void> result = await repository.markReminderSent(
        'rem-1',
      );
      expect(result.isRight(), isTrue);
    });

    test('skip passes id and reason to data source', () async {
      final Either<Failure, void> result = await repository.skipReminder(
        'rem-1',
        reason: 'العميل دفع كاش',
      );
      expect(result.isRight(), isTrue);
      expect(dataSource.lastSkippedId, 'rem-1');
      expect(dataSource.lastSkipReason, 'العميل دفع كاش');
    });

    test('skip without reason sends {} body, not empty', () async {
      final Either<Failure, void> result = await repository.skipReminder(
        'rem-1',
      );
      expect(result.isRight(), isTrue);
      expect(dataSource.lastSkipReason, isNull);
      expect(const SkipReminderRequest().toJson(), <String, dynamic>{});
    });
  });

  group('getResultsReport', () {
    test('returns mapped results report', () async {
      final Either<Failure, ResultsReport> result = await repository
          .getResultsReport('month');

      expect(result.isRight(), isTrue);
      final ResultsReport report = result.getOrElse(() => const ResultsReport());
      expect(report.period, 'month');
      expect(report.remindersSent, 42);
      expect(report.collectedAfterReminder, 18300);
      expect(report.overdueCount, 5);
    });
  });

  group('getReminderSettings', () {
    test('manual is default and automatic locked when not configured',
        () async {
      final Either<Failure, ReminderSettings> result = await repository
          .getReminderSettings();
      expect(result.isRight(), isTrue);
      final ReminderSettings settings = result.getOrElse(
        () => const ReminderSettings(),
      );
      expect(settings.mode, 'manual');
      expect(settings.isAutomaticAvailable, isFalse);
    });

    test('automatic available only when server configured and enabled',
        () async {
      dataSource.autoConfigured = true;
      final Either<Failure, ReminderSettings> result = await repository
          .getReminderSettings();
      final ReminderSettings settings = result.getOrElse(
        () => const ReminderSettings(),
      );
      expect(settings.mode, 'automatic');
      expect(settings.isAutomaticAvailable, isTrue);
    });
  });

  group('getMonthlyResultsReport', () {
    test('returns mapped monthly report with suggested fee', () async {
      final Either<Failure, MonthlyResultsReport> result = await repository
          .getMonthlyResultsReport(2026, 12);
      expect(result.isRight(), isTrue);
      expect(dataSource.lastMonthlyYear, 2026);
      expect(dataSource.lastMonthlyMonth, 12);
      final MonthlyResultsReport report = result.getOrElse(
        () => const MonthlyResultsReport(),
      );
      expect(report.remindersSent, 42);
      expect(report.collectedAfterReminder, 18300);
      expect(report.overdueAmount, 2500);
      expect(report.suggestedFee, 549);
      expect(report.isEmpty, isFalse);
    });

    test('returns failure when offline', () async {
      networkInfo.connected = false;
      final Either<Failure, MonthlyResultsReport> result = await repository
          .getMonthlyResultsReport(2026, 12);
      expect(result.isLeft(), isTrue);
    });
  });
}
