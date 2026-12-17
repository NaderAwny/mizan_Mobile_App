import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class MarkReminderSentUseCase implements BaseUsecase<String, void> {
  final ReminderRepository _repository;

  MarkReminderSentUseCase(this._repository);

  @override
  Future<Either<Failure, void>> execute(String id) async {
    return await _repository.markReminderSent(id);
  }
}
