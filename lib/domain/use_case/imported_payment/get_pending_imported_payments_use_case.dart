import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';
import 'package:mizan/domain/repository/imported_payment/imported_payment_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class GetPendingImportedPaymentsUseCase
    implements BaseUsecase<void, List<ImportedPayment>> {
  final ImportedPaymentRepository _repository;

  GetPendingImportedPaymentsUseCase(this._repository);

  @override
  Future<Either<Failure, List<ImportedPayment>>> execute(void input) async {
    return await _repository.getPendingImportedPayments();
  }
}
