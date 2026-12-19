import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/raas/ledger_scan.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:mizan/domain/model/raas/telegram_link.dart';

abstract class RaasRepository {
  Future<Either<Failure, TeamOverview>> getTeamOverview();
  Future<Either<Failure, List<LedgerLine>>> scanLedger(File image);
  Future<Either<Failure, Uint8List>> speak(String text);

  /// لينك ربط تيليجرام لعميل — [localPhone] لحساب صحة الرقم محلياً
  /// لو الباك إند ما رجّعش hasValidPhone.
  Future<Either<Failure, TelegramLinkStatus>> createCustomerTelegramLink(
    String contactId, {
    String localPhone = '',
  });

  Future<Either<Failure, TelegramLinkStatus>> getCustomerTelegramStatus(
    String contactId, {
    String localPhone = '',
  });

  /// إلغاء ربط/موافقة العميل — بيوقف كل التذكيرات لحد ما يربط من جديد.
  Future<Either<Failure, TelegramLinkStatus>> revokeCustomerTelegramLink(
    String contactId, {
    String localPhone = '',
  });
}
