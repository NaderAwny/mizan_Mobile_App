import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/data_source/reminder/reminder_remote_data_source.dart';
import 'package:mizan/data/mapper/reminder/reminder_mapper.dart';
import 'package:mizan/data/network/error_handler.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/data/request/reminder_request/reminder_request.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/reminders_responses/reminders_responses.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';

@LazySingleton(as: ReminderRepository)
class ReminderRepositoryImpl implements ReminderRepository {
  final ReminderRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  ReminderRepositoryImpl(this._remoteDataSource, this._networkInfo);

  @override
  Future<Either<Failure, List<ReminderQueueItem>>> getTodayQueue() async {
    if (await _networkInfo.isConnected) {
      try {
        final RemindersQueueResponse response = await _remoteDataSource
            .getTodayQueue();
        if (response.success == true) {
          return Right(response.data.toDomain());
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> markReminderSent(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final BaseResponse response = await _remoteDataSource
            .markReminderSent(id);
        if (response.success == true) {
          return const Right(null);
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> skipReminder(
    String id, {
    String? reason,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final BaseResponse response = await _remoteDataSource.skipReminder(
          id,
          SkipReminderRequest(reason: reason),
        );
        if (response.success == true) {
          return const Right(null);
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, ResultsReport>> getResultsReport(
    String period,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final ResultsReportResponse response = await _remoteDataSource
            .getResultsReport(period);
        if (response.success == true) {
          return Right(response.data.toDomain());
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, ReminderSettings>> getReminderSettings() async {
    if (await _networkInfo.isConnected) {
      try {
        final ReminderSettingsResponse response = await _remoteDataSource
            .getReminderSettings();
        if (response.success == true) {
          return Right(response.data.toDomain());
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, MonthlyResultsReport>> getMonthlyResultsReport(
    int year,
    int month,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final MonthlyResultsReportResponse response = await _remoteDataSource
            .getMonthlyResultsReport(year, month);
        if (response.success == true) {
          return Right(
            response.data.toDomain(fallbackYear: year, fallbackMonth: month),
          );
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }
}
