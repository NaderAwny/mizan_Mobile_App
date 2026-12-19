import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/raas/ledger_scan.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:mizan/domain/repository/raas/raas_repository.dart';
import 'package:mizan/domain/use_case/base_usecase.dart';

class GetTeamOverviewUseCase implements BaseUsecase<void, TeamOverview> {
  final RaasRepository _repository;
  GetTeamOverviewUseCase(this._repository);

  @override
  Future<Either<Failure, TeamOverview>> execute([void input]) =>
      _repository.getTeamOverview();
}

class ScanLedgerUseCase implements BaseUsecase<File, List<LedgerLine>> {
  final RaasRepository _repository;
  ScanLedgerUseCase(this._repository);

  @override
  Future<Either<Failure, List<LedgerLine>>> execute(File input) =>
      _repository.scanLedger(input);
}

class SpeakTextUseCase implements BaseUsecase<String, Uint8List> {
  final RaasRepository _repository;
  SpeakTextUseCase(this._repository);

  @override
  Future<Either<Failure, Uint8List>> execute(String input) =>
      _repository.speak(input);
}
