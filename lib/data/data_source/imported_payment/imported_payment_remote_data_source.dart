import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/app_api.dart';
import 'package:mizan/data/request/imported_payment_request/imported_payment_request.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/imported_payments_responses/imported_payments_responses.dart';

abstract class ImportedPaymentRemoteDataSource {
  /// POST /api/imported-payments
  Future<BaseResponse> createImportedPayment(
    CreateImportedPaymentRequest request,
  );

  /// GET /api/imported-payments?status=pending
  Future<ImportedPaymentsResponse> getPendingImportedPayments();

  /// POST /api/imported-payments/{id}/confirm
  Future<BaseResponse> confirmImportedPayment(
    String id,
    ConfirmImportedPaymentRequest request,
  );

  /// POST /api/imported-payments/{id}/ignore
  Future<BaseResponse> ignoreImportedPayment(String id);
}

@LazySingleton(as: ImportedPaymentRemoteDataSource)
class ImportedPaymentRemoteDataSourceImpl
    implements ImportedPaymentRemoteDataSource {
  final AppServiceClient _appServiceClient;

  ImportedPaymentRemoteDataSourceImpl(this._appServiceClient);

  @override
  Future<BaseResponse> createImportedPayment(
    CreateImportedPaymentRequest request,
  ) {
    return _appServiceClient.createImportedPayment(request.toJson());
  }

  @override
  Future<ImportedPaymentsResponse> getPendingImportedPayments() {
    return _appServiceClient.getImportedPayments('pending');
  }

  @override
  Future<BaseResponse> confirmImportedPayment(
    String id,
    ConfirmImportedPaymentRequest request,
  ) {
    // الباك إند بيطلب body دايماً — من غير ربط بيتبعت {} مش body فاضي
    final Map<String, dynamic> body = <String, dynamic>{...request.toJson()};
    return _appServiceClient.confirmImportedPayment(id, body);
  }

  @override
  Future<BaseResponse> ignoreImportedPayment(String id) {
    return _appServiceClient.ignoreImportedPayment(
      id,
      const <String, dynamic>{},
    );
  }
}
