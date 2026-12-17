import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/data_source/installment/installment_remote_data_source.dart';
import 'package:mizan/data/mapper/installment/installments_dashboard_mapper.dart';
import 'package:mizan/data/mapper/installment/installments_history_mapper.dart';
import 'package:mizan/data/mapper/installment/pay_installment_mapper.dart';
import 'package:mizan/data/network/error_handler.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/data/response/installments_dashboard_responses/installments_dashboard_responses.dart';
import 'package:mizan/data/response/installments_history_responses/installments_history_responses.dart';
import 'package:mizan/data/response/pay_installment_responses/pay_installment_responses.dart';
import 'package:mizan/domain/model/installments_dashboard_model/installments_dashboard_model.dart';
import 'package:mizan/domain/model/installments_history_model/installments_history_model.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/domain/repository/installment/installment_repository.dart';

@LazySingleton(as: InstallmentRepository)
class InstallmentRepositoryImpl implements InstallmentRepository {
  final InstallmentRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  InstallmentRepositoryImpl(this._remoteDataSource, this._networkInfo);

  @override
  Future<Either<Failure, TransactionbyidModel>> payInstallment(
    String installmentId,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final PayInstallmentResponse response = await _remoteDataSource
            .payInstallment(installmentId);
        if (response.success == true) {
          return Right(response.toDomain());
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
  Future<Either<Failure, InstallmentsDashboardModel>>
  getInstallmentsDashboard() async {
    if (await _networkInfo.isConnected) {
      try {
        final InstallmentsDashboardResponse response = await _remoteDataSource
            .getInstallmentsDashboard();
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
  Future<Either<Failure, InstallmentsHistoryPage>> getInstallmentsHistory({
    required String status,
    required int page,
    required int pageSize,
  }) async {
    if (await _networkInfo.isConnected) {
      try {
        final InstallmentsHistoryResponse response = await _remoteDataSource
            .getInstallmentsHistory(
              status: status,
              page: page,
              pageSize: pageSize,
            );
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
}
