import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class GetReminderSettingsUseCase implements BaseUsecase<void, ReminderSettings> {
  final ReminderRepository _repository;

  GetReminderSettingsUseCase(this._repository);

  @override
  Future<Either<Failure, ReminderSettings>> execute(void input) async {
    return await _repository.getReminderSettings();
  }
}
