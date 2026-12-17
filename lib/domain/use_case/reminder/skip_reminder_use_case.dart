import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class SkipReminderUseCase implements BaseUsecase<SkipReminderParams, void> {
  final ReminderRepository _repository;

  SkipReminderUseCase(this._repository);

  @override
  Future<Either<Failure, void>> execute(SkipReminderParams params) async {
    return await _repository.skipReminder(params.id, reason: params.reason);
  }
}

class SkipReminderParams {
  final String id;
  final String? reason;

  SkipReminderParams({required this.id, this.reason});
}
