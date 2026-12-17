import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/payment_notification_parser.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/repository/imported_payment/imported_payment_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

@injectable
class SubmitImportedPaymentUseCase
    implements BaseUsecase<ParsedImportedPayment, void> {
  final ImportedPaymentRepository _repository;

  SubmitImportedPaymentUseCase(this._repository);

  @override
  Future<Either<Failure, void>> execute(ParsedImportedPayment input) async {
    return await _repository.submitImportedPayment(input);
  }
}
