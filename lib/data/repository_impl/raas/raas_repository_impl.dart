import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:mizan/data/data_source/raas/raas_remote_data_source.dart';
import 'package:mizan/data/mapper/raas/raas_mapper.dart';
import 'package:mizan/data/network/error_handler.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/domain/model/raas/ledger_scan.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:mizan/domain/model/raas/telegram_link.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/domain/repository/raas/raas_repository.dart';

class RaasRepositoryImpl implements RaasRepository {
  final RaasRemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  RaasRepositoryImpl(this._remoteDataSource, this._networkInfo);

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() run) async {
    if (!await _networkInfo.isConnected) {
      return Left<Failure, T>(DataSource.NO_INTERNET_CONNECTION.getFailure());
    }
    try {
      return Right<Failure, T>(await run());
    } catch (error) {
      return Left<Failure, T>(ErrorHandler.handle(error).failure);
    }
  }

  @override
  Future<Either<Failure, TeamOverview>> getTeamOverview() {
    return _guard<TeamOverview>(() async {
      final Map<String, dynamic> json =
          await _remoteDataSource.getTeamOverview();
      return teamOverviewFromJson(json);
    });
  }

  @override
  Future<Either<Failure, List<LedgerLine>>> scanLedger(File image) {
    return _guard<List<LedgerLine>>(() async {
      final Map<String, dynamic> json =
          await _remoteDataSource.scanLedger(image);
      return ledgerLinesFromJson(json);
    });
  }

  @override
  Future<Either<Failure, Uint8List>> speak(String text) {
    return _guard<Uint8List>(() => _remoteDataSource.speak(text));
  }

  /// غياب الـ endpoint (لسه بيتبني في الباك إند) بيتحول لرسالة واضحة
  /// بدل خطأ 404 خام.
  Either<Failure, TelegramLinkStatus> _telegramFailure(Failure failure) {
    if (isTelegramEndpointMissing(failure.code)) {
      return Left<Failure, TelegramLinkStatus>(
        Failure(failure.code, AppStrings.raasTelegramUnavailable),
      );
    }
    return Left<Failure, TelegramLinkStatus>(failure);
  }

  Future<Either<Failure, TelegramLinkStatus>> _telegramCall(
    Future<Map<String, dynamic>> Function() call, {
    String localPhone = '',
  }) async {
    final Either<Failure, TelegramLinkStatus> result =
        await _guard<TelegramLinkStatus>(() async {
      final Map<String, dynamic> json = await call();
      return telegramLinkFromJson(json, localPhone: localPhone);
    });
    return result.fold(_telegramFailure, Right<Failure, TelegramLinkStatus>.new);
  }

  @override
  Future<Either<Failure, TelegramLinkStatus>> createCustomerTelegramLink(
    String contactId, {
    String localPhone = '',
  }) {
    return _telegramCall(
      () => _remoteDataSource.createCustomerTelegramLink(contactId),
      localPhone: localPhone,
    );
  }

  @override
  Future<Either<Failure, TelegramLinkStatus>> getCustomerTelegramStatus(
    String contactId, {
    String localPhone = '',
  }) {
    return _telegramCall(
      () => _remoteDataSource.getCustomerTelegramStatus(contactId),
      localPhone: localPhone,
    );
  }

  @override
  Future<Either<Failure, TelegramLinkStatus>> revokeCustomerTelegramLink(
    String contactId, {
    String localPhone = '',
  }) {
    return _telegramCall(
      () => _remoteDataSource.revokeCustomerTelegramLink(contactId),
      localPhone: localPhone,
    );
  }
}
