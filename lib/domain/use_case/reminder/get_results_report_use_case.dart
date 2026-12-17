import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class GetResultsReportUseCase implements BaseUsecase<String, ResultsReport> {
  final ReminderRepository _repository;

  GetResultsReportUseCase(this._repository);

  /// [period] = 'week' أو 'month'
  @override
  Future<Either<Failure, ResultsReport>> execute(String period) async {
    return await _repository.getResultsReport(period);
  }
}
