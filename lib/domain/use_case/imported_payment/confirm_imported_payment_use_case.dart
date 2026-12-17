import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/repository/imported_payment/imported_payment_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

class ConfirmImportedPaymentParams {
  final String id;
  final String? contactId;
  final String? installmentId;

  const ConfirmImportedPaymentParams({
    required this.id,
    this.contactId,
    this.installmentId,
  });
}

@injectable
class ConfirmImportedPaymentUseCase
    implements BaseUsecase<ConfirmImportedPaymentParams, void> {
  final ImportedPaymentRepository _repository;

  ConfirmImportedPaymentUseCase(this._repository);

  @override
  Future<Either<Failure, void>> execute(
    ConfirmImportedPaymentParams input,
  ) async {
    return await _repository.confirmImportedPayment(
      input.id,
      contactId: input.contactId,
      installmentId: input.installmentId,
    );
  }
}
