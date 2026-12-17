import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/domain/repository/contact/contact_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class SetWhatsAppOptInContactUseCase
    implements BaseUsecase<SetWhatsAppOptInParams, Contact> {
  final ContactRepository _repository;

  SetWhatsAppOptInContactUseCase(this._repository);

  @override
  Future<Either<Failure, Contact>> execute(SetWhatsAppOptInParams params) =>
      _repository.setWhatsAppOptIn(params.id, params.optIn);
}

class SetWhatsAppOptInParams {
  final String id;
  final bool optIn;

  const SetWhatsAppOptInParams({required this.id, required this.optIn});
}
