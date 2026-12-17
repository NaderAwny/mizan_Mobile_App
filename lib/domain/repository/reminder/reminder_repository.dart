import 'package:dartz/dartz.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';

abstract class ReminderRepository {
  /// GET /api/reminders/queue/today
  Future<Either<Failure, List<ReminderQueueItem>>> getTodayQueue();

  /// POST /api/reminders/{id}/mark-sent
  Future<Either<Failure, void>> markReminderSent(String id);

  /// POST /api/reminders/{id}/skip
  Future<Either<Failure, void>> skipReminder(String id, {String? reason});

  /// GET /api/reports/results?period=week|month
  Future<Either<Failure, ResultsReport>> getResultsReport(String period);

  /// GET /api/reminders/settings
  Future<Either<Failure, ReminderSettings>> getReminderSettings();

  /// GET /api/reports/results/monthly?year=&month=
  Future<Either<Failure, MonthlyResultsReport>> getMonthlyResultsReport(
    int year,
    int month,
  );
}
