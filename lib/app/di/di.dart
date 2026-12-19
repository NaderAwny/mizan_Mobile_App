import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:mizan/data/data_source/raas/raas_remote_data_source.dart';
import 'package:mizan/data/network/network_info.dart';
import 'package:mizan/data/repository_impl/raas/raas_repository_impl.dart';
import 'package:mizan/domain/repository/raas/raas_repository.dart';
import 'package:mizan/domain/use_case/contact/create_contact_use_case.dart';
import 'package:mizan/domain/use_case/contact/get_contacts_use_case.dart';
import 'package:mizan/domain/use_case/raas/get_team_overview_use_case.dart';
import 'package:mizan/domain/use_case/transaction/create_transaction_use_case.dart';
import 'package:mizan/presentation/ledger/ledger_scan_cubit.dart';
import 'package:mizan/presentation/live_execution/live_execution_cubit.dart';
import 'package:mizan/presentation/team/team_overview_cubit.dart';
import '../services/assistant_audio_service.dart';
import '../services/data_refresh_manager.dart';
import '../services/floating_assistant_service.dart';
import '../services/raas_settings_service.dart';
import '../services/speech_output_service.dart';
import '../services/spoken_notification_service.dart';
import 'di.config.dart';
import '../services/domain_text_normalizer.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init', // default
  preferRelativeImports: true, // default
  asExtension: true, // default
)
Future<void> configureDependencies() async {
  // SharedPreferences async — لازم يتسجل قبل getIt.init()
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => prefs);
  getIt.init();

  if (!getIt.isRegistered<AssistantAudioService>()) {
    getIt.registerLazySingleton<AssistantAudioService>(
      () => AssistantAudioServiceImpl(prefs),
    );
  }
  if (!getIt.isRegistered<DomainTextNormalizer>()) {
    getIt.registerLazySingleton<DomainTextNormalizer>(
      () => DomainTextNormalizer(),
    );
  }

  // ── RaaS v2 (تسجيل يدوي بنفس نمط AssistantAudioService، من غير
  // ما نحتاج build_runner لملفات generated جديدة) ──
  if (!getIt.isRegistered<RaasRepository>()) {
    getIt.registerLazySingleton<RaasRepository>(
      () => RaasRepositoryImpl(
        RaasRemoteDataSourceImpl(getIt<Dio>()),
        getIt<NetworkInfo>(),
      ),
    );
  }
  if (!getIt.isRegistered<RaasSettingsService>()) {
    getIt.registerLazySingleton<RaasSettingsService>(
      () => RaasSettingsService(prefs),
    );
  }
  if (!getIt.isRegistered<SpeechOutputService>()) {
    getIt.registerLazySingleton<SpeechOutputService>(
      () => SpeechOutputService(getIt<RaasRepository>(), prefs),
    );
  }
  if (!getIt.isRegistered<SpokenNotificationService>()) {
    getIt.registerLazySingleton<SpokenNotificationService>(
      () => SpokenNotificationService(
        getIt<RaasSettingsService>(),
        getIt<SpeechOutputService>(),
      ),
    );
  }
  if (!getIt.isRegistered<FloatingAssistantService>()) {
    getIt.registerLazySingleton<FloatingAssistantService>(
      () => FloatingAssistantService(),
    );
  }
  if (!getIt.isRegistered<LiveExecutionCubit>()) {
    getIt.registerLazySingleton<LiveExecutionCubit>(
      () => LiveExecutionCubit(),
    );
  }
  if (!getIt.isRegistered<TeamOverviewCubit>()) {
    getIt.registerFactory<TeamOverviewCubit>(
      () => TeamOverviewCubit(
        GetTeamOverviewUseCase(getIt<RaasRepository>()),
        getIt<RaasSettingsService>(),
      ),
    );
  }
  if (!getIt.isRegistered<LedgerScanCubit>()) {
    getIt.registerFactory<LedgerScanCubit>(
      () => LedgerScanCubit(
        ScanLedgerUseCase(getIt<RaasRepository>()),
        getIt<GetContactsUseCase>(),
        getIt<CreateContactUseCase>(),
        getIt<CreateTransactionUseCase>(),
        getIt<DataRefreshManager>(),
      ),
    );
  }
}
