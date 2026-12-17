import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class GetTodayRemindersUseCase
    implements BaseUsecase<void, List<ReminderQueueItem>> {
  final ReminderRepository _repository;

  GetTodayRemindersUseCase(this._repository);

  @override
  Future<Either<Failure, List<ReminderQueueItem>>> execute(void input) async {
    return await _repository.getTodayQueue();
  }
}
