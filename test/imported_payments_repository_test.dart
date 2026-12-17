import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/app/services/payment_notification_parser.dart';
import 'package:mizan/data/data_source/imported_payment/imported_payment_remote_data_source.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/data/repository_impl/imported_payment/imported_payment_repository_impl.dart';
import 'package:mizan/data/request/imported_payment_request/imported_payment_request.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/imported_payments_responses/imported_payments_responses.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';

class FakeNetworkInfo implements NetworkInfo {
  bool connected = true;
  @override
  Future<bool> get isConnected => Future<bool>.value(connected);
}

class FakeImportedPaymentRemoteDataSource
    implements ImportedPaymentRemoteDataSource {
  bool shouldThrow = false;
  bool successResponse = true;
  CreateImportedPaymentRequest? lastCreated;
  String? lastConfirmedId;
  ConfirmImportedPaymentRequest? lastConfirmRequest;
  String? lastIgnoredId;

  @override
  Future<BaseResponse> createImportedPayment(
    CreateImportedPaymentRequest request,
  ) async {
    if (shouldThrow) throw Exception('Network failed');
    lastCreated = request;
    return BaseResponse(success: successResponse, message: 'ok');
  }

  @override
  Future<ImportedPaymentsResponse> getPendingImportedPayments() async {
    if (shouldThrow) throw Exception('Network failed');
    return ImportedPaymentsResponse(
      success: successResponse,
      message: successResponse ? 'Success' : 'Failed',
      data: successResponse
          ? ImportedPaymentsData(
              totalCount: 1,
              items: <ImportedPaymentData>[
                ImportedPaymentData(
                  id: 'pay-1',
                  provider: 'VodafoneCash',
                  amount: 500,
                  direction: 'Incoming',
                  senderName: 'أحمد محمد',
                  senderPhone: '01012345678',
                  externalReference: '123456789',
                  occurredAt: '2026-12-17T10:30:00Z',
                  status: 'Pending',
                  confidence: 0.95,
                  suggestedContactId: 'contact-1',
                  suggestedContactName: 'أحمد محمد',
                  suggestedInstallmentId: 'inst-1',
                  suggestionReason: 'مبلغ مطابق لقسط مستحق',
                ),
              ],
            )
          : null,
    );
  }

  @override
  Future<BaseResponse> confirmImportedPayment(
    String id,
    ConfirmImportedPaymentRequest request,
  ) async {
    if (shouldThrow) throw Exception('Network failed');
    lastConfirmedId = id;
    lastConfirmRequest = request;
    return BaseResponse(success: successResponse, message: 'ok');
  }

  @override
  Future<BaseResponse> ignoreImportedPayment(String id) async {
    if (shouldThrow) throw Exception('Network failed');
    lastIgnoredId = id;
    return BaseResponse(success: successResponse, message: 'ok');
  }
}

void main() {
  late FakeImportedPaymentRemoteDataSource dataSource;
  late FakeNetworkInfo networkInfo;
  late ImportedPaymentRepositoryImpl repository;

  setUp(() {
    dataSource = FakeImportedPaymentRemoteDataSource();
    networkInfo = FakeNetworkInfo();
    repository = ImportedPaymentRepositoryImpl(dataSource, networkInfo);
  });

  final ParsedImportedPayment parsed = ParsedImportedPayment(
    provider: 'VodafoneCash',
    amount: 500,
    direction: 'Incoming',
    senderName: 'أحمد محمد',
    senderPhone: '01012345678',
    externalReference: '123456789',
    occurredAt: DateTime.utc(2026, 12, 17, 10, 30),
    confidence: 0.95,
  );

  group('ImportedPaymentRepositoryImpl', () {
    test('submit بيرسل الحقول المستخرجة بس', () async {
      final Either<Failure, void> result = await repository
          .submitImportedPayment(parsed);

      expect(result.isRight(), isTrue);
      expect(dataSource.lastCreated?.provider, 'VodafoneCash');
      expect(dataSource.lastCreated?.amount, 500);
      expect(dataSource.lastCreated?.externalReference, '123456789');
      expect(dataSource.lastCreated?.occurredAt, '2026-12-17T10:30:00.000Z');
    });

    test('getPending بيحوّل الاستجابة لموديل الدومين مع الاقتراح', () async {
      final Either<Failure, List<ImportedPayment>> result = await repository
          .getPendingImportedPayments();

      expect(result.isRight(), isTrue);
      final List<ImportedPayment> items = result.getOrElse(
        () => <ImportedPayment>[],
      );
      expect(items, hasLength(1));
      expect(items.first.amount, 500);
      expect(items.first.suggestedContactName, 'أحمد محمد');
      expect(items.first.suggestedInstallmentId, 'inst-1');
    });

    test('confirm بيبعت الربط المقترح', () async {
      final Either<Failure, void> result = await repository
          .confirmImportedPayment(
            'pay-1',
            contactId: 'contact-1',
            installmentId: 'inst-1',
          );

      expect(result.isRight(), isTrue);
      expect(dataSource.lastConfirmedId, 'pay-1');
      expect(dataSource.lastConfirmRequest?.contactId, 'contact-1');
      expect(dataSource.lastConfirmRequest?.installmentId, 'inst-1');
    });

    test('ignore بينادي الـ endpoint الصح', () async {
      final Either<Failure, void> result = await repository
          .ignoreImportedPayment('pay-1');

      expect(result.isRight(), isTrue);
      expect(dataSource.lastIgnoredId, 'pay-1');
    });

    test('من غير نت بيرجع Failure من غير ما ينادي السيرفر', () async {
      networkInfo.connected = false;

      final Either<Failure, void> result = await repository
          .submitImportedPayment(parsed);

      expect(result.isLeft(), isTrue);
      expect(dataSource.lastCreated, isNull);
    });

    test('استجابة فاشلة من السيرفر بترجع Failure', () async {
      dataSource.successResponse = false;

      final Either<Failure, List<ImportedPayment>> result = await repository
          .getPendingImportedPayments();

      expect(result.isLeft(), isTrue);
    });
  });
}
