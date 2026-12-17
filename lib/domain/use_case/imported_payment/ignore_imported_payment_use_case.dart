import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/repository/imported_payment/imported_payment_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class IgnoreImportedPaymentUseCase implements BaseUsecase<String, void> {
  final ImportedPaymentRepository _repository;

  IgnoreImportedPaymentUseCase(this._repository);

  @override
  Future<Either<Failure, void>> execute(String id) async {
    return await _repository.ignoreImportedPayment(id);
  }
}
