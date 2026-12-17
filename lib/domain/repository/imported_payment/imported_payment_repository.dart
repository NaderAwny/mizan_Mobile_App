import 'package:dartz/dartz.dart';
import 'package:mizan/app/services/payment_notification_parser.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';

abstract class ImportedPaymentRepository {
  /// POST /api/imported-payments — إرسال عملية مستخرجة على الجهاز.
  /// النص الخام للإشعار لا يُرسل أبداً، الحقول المستخرجة فقط.
  Future<Either<Failure, void>> submitImportedPayment(
    ParsedImportedPayment payment,
  );

  /// GET /api/imported-payments?status=pending
  Future<Either<Failure, List<ImportedPayment>>> getPendingImportedPayments();

  /// POST /api/imported-payments/{id}/confirm
  Future<Either<Failure, void>> confirmImportedPayment(
    String id, {
    String? contactId,
    String? installmentId,
  });

  /// POST /api/imported-payments/{id}/ignore
  Future<Either<Failure, void>> ignoreImportedPayment(String id);
}
