import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/payment_notification_parser.dart';
import 'package:mizan/data/data_source/imported_payment/imported_payment_remote_data_source.dart';
import 'package:mizan/data/mapper/imported_payment/imported_payment_mapper.dart';
import 'package:mizan/data/network/error_handler.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/data/request/imported_payment_request/imported_payment_request.dart';
import 'package:mizan/data/response/base_responses/base_responses.dart';
import 'package:mizan/data/response/imported_payments_responses/imported_payments_responses.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';
import 'package:mizan/domain/repository/imported_payment/imported_payment_repository.dart';

@LazySingleton(as: ImportedPaymentRepository)
class ImportedPaymentRepositoryImpl implements ImportedPaymentRepository {
  final ImportedPaymentRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  ImportedPaymentRepositoryImpl(this._remoteDataSource, this._networkInfo);

  @override
  Future<Either<Failure, void>> submitImportedPayment(
    ParsedImportedPayment payment,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final BaseResponse response = await _remoteDataSource
            .createImportedPayment(
              CreateImportedPaymentRequest(
                provider: payment.provider,
                amount: payment.amount,
                direction: payment.direction,
                senderName: payment.senderName,
                senderPhone: payment.senderPhone,
                externalReference: payment.externalReference,
                occurredAt: payment.occurredAt.toUtc().toIso8601String(),
                confidence: payment.confidence,
              ),
            );
        if (response.success == true) {
          return const Right(null);
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, List<ImportedPayment>>>
  getPendingImportedPayments() async {
    if (await _networkInfo.isConnected) {
      try {
        final ImportedPaymentsResponse response = await _remoteDataSource
            .getPendingImportedPayments();
        if (response.success == true) {
          return Right(response.data.toDomain());
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> confirmImportedPayment(
    String id, {
    String? contactId,
    String? installmentId,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final BaseResponse response = await _remoteDataSource
            .confirmImportedPayment(
              id,
              ConfirmImportedPaymentRequest(
                contactId: contactId,
                installmentId: installmentId,
              ),
            );
        if (response.success == true) {
          return const Right(null);
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> ignoreImportedPayment(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final BaseResponse response = await _remoteDataSource
            .ignoreImportedPayment(id);
        if (response.success == true) {
          return const Right(null);
        } else {
          return Left(
            Failure(
              ApiInternalStatus.FAILURE,
              response.message ?? ResponseMessage.DEAFULT,
            ),
          );
        }
      } catch (error) {
        return Left(ErrorHandler.handle(error).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
  }
}
