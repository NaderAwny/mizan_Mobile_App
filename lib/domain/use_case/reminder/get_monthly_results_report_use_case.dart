import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class GetMonthlyResultsReportUseCase
    implements BaseUsecase<MonthlyResultsParams, MonthlyResultsReport> {
  final ReminderRepository _repository;

  GetMonthlyResultsReportUseCase(this._repository);

  @override
  Future<Either<Failure, MonthlyResultsReport>> execute(
    MonthlyResultsParams params,
  ) async {
    return await _repository.getMonthlyResultsReport(params.year, params.month);
  }
}

class MonthlyResultsParams {
  final int year;
  final int month;

  const MonthlyResultsParams({required this.year, required this.month});
}
