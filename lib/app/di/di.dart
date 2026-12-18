import 'package:flutter_tts/flutter_tts.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/assistant_audio_service.dart';
import '../services/assistant_tts_service.dart';
import 'di.config.dart';
import '../services/domain_text_normalizer.dart';
import '../services/payment_capture_service.dart';
import '../../data/data_source/imported_payment/imported_payment_remote_data_source.dart';
import '../../data/local/imported_payment_local_queue.dart';
import '../../data/local/token_local_data_source.dart';
import '../../data/network/app_api.dart';
import '../../data/network/network_info.dart';
import '../../data/repository_impl/imported_payment/imported_payment_repository_impl.dart';
import '../../domain/repository/imported_payment/imported_payment_repository.dart';
import '../../domain/use_case/imported_payment/confirm_imported_payment_use_case.dart';
import '../../domain/use_case/imported_payment/get_pending_imported_payments_use_case.dart';
import '../../domain/use_case/imported_payment/ignore_imported_payment_use_case.dart';
import '../../domain/use_case/imported_payment/submit_imported_payment_use_case.dart';
import '../../presentation/imported_payments/imported_payments_cubit/imported_payments_cubit.dart';
import '../../data/data_source/reminder/reminder_remote_data_source.dart';
import '../../data/local/reminder_settings_local_data_source.dart';
import '../../data/repository_impl/reminder/reminder_repository_impl.dart';
import '../../domain/repository/contact/contact_repository.dart';
import '../../domain/repository/reminder/reminder_repository.dart';
import '../../domain/use_case/contact/delete_contact_use_case.dart';
import '../../domain/use_case/contact/get_contact_profile_use_case.dart';
import '../../domain/use_case/contact/set_whatsapp_opt_in_contact_use_case.dart';
import '../../domain/use_case/contact/toggle_vip_contact_use_case.dart';
import '../../domain/use_case/reminder/get_monthly_results_report_use_case.dart';
import '../../domain/use_case/reminder/get_reminder_settings_use_case.dart';
import '../../domain/use_case/reminder/get_results_report_use_case.dart';
import '../../domain/use_case/reminder/get_today_reminders_use_case.dart';
import '../../domain/use_case/reminder/mark_reminder_sent_use_case.dart';
import '../../domain/use_case/reminder/skip_reminder_use_case.dart';
import '../../presentation/customers/contact_profile_cubit/contact_profile_cubit.dart';
import '../../presentation/reminders/monthly_results_cubit/monthly_results_cubit.dart';
import '../../presentation/reminders/reminder_settings_cubit/reminder_settings_cubit.dart';
import '../../presentation/reminders/reminders_cubit/reminders_cubit.dart';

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
  // FlutterTts لازم يبقى مسجل قبل ما أي خدمة تطلبه من GetIt
  // (AssistantTtsService بياخده في الـ constructor بعد توليد injectable).
  if (!getIt.isRegistered<FlutterTts>()) {
    getIt.registerLazySingleton<FlutterTts>(() => FlutterTts());
  }
  if (!getIt.isRegistered<AssistantTtsService>()) {
    getIt.registerLazySingleton<AssistantTtsService>(
      () => AssistantTtsServiceImpl(prefs),
    );
  }
  if (!getIt.isRegistered<DomainTextNormalizer>()) {
    getIt.registerLazySingleton<DomainTextNormalizer>(
      () => DomainTextNormalizer(),
    );
  }

  // Sprint 3: التقاط عمليات المحفظة — تسجيل يدوي محروس لحد ما
  // build_runner يولّد di.config.dart من الـ annotations.
  if (!getIt.isRegistered<ImportedPaymentRemoteDataSource>()) {
    getIt.registerLazySingleton<ImportedPaymentRemoteDataSource>(
      () => ImportedPaymentRemoteDataSourceImpl(getIt<AppServiceClient>()),
    );
  }
  if (!getIt.isRegistered<ImportedPaymentRepository>()) {
    getIt.registerLazySingleton<ImportedPaymentRepository>(
      () => ImportedPaymentRepositoryImpl(
        getIt<ImportedPaymentRemoteDataSource>(),
        getIt<NetworkInfo>(),
      ),
    );
  }
  if (!getIt.isRegistered<SubmitImportedPaymentUseCase>()) {
    getIt.registerLazySingleton<SubmitImportedPaymentUseCase>(
      () => SubmitImportedPaymentUseCase(getIt<ImportedPaymentRepository>()),
    );
  }
  if (!getIt.isRegistered<GetPendingImportedPaymentsUseCase>()) {
    getIt.registerLazySingleton<GetPendingImportedPaymentsUseCase>(
      () => GetPendingImportedPaymentsUseCase(
        getIt<ImportedPaymentRepository>(),
      ),
    );
  }
  if (!getIt.isRegistered<ConfirmImportedPaymentUseCase>()) {
    getIt.registerLazySingleton<ConfirmImportedPaymentUseCase>(
      () => ConfirmImportedPaymentUseCase(getIt<ImportedPaymentRepository>()),
    );
  }
  if (!getIt.isRegistered<IgnoreImportedPaymentUseCase>()) {
    getIt.registerLazySingleton<IgnoreImportedPaymentUseCase>(
      () => IgnoreImportedPaymentUseCase(getIt<ImportedPaymentRepository>()),
    );
  }
  if (!getIt.isRegistered<ImportedPaymentsCubit>()) {
    getIt.registerLazySingleton<ImportedPaymentsCubit>(
      () => ImportedPaymentsCubit(
        getIt<GetPendingImportedPaymentsUseCase>(),
        getIt<ConfirmImportedPaymentUseCase>(),
        getIt<IgnoreImportedPaymentUseCase>(),
      ),
    );
  }
  if (!getIt.isRegistered<PaymentCaptureService>()) {
    getIt.registerLazySingleton<PaymentCaptureService>(
      () => PaymentCaptureService(
        ImportedPaymentLocalQueue(prefs),
        getIt<TokenLocalDataSource>(),
        getIt<SubmitImportedPaymentUseCase>(),
      ),
    );
  }

  // Sprint 1 + 4: التذكيرات وإعداداتها والتقرير الشهري — تسجيل يدوي
  // محروس لحد ما build_runner يولّد di.config.dart من الـ annotations.
  if (!getIt.isRegistered<ReminderRemoteDataSource>()) {
    getIt.registerLazySingleton<ReminderRemoteDataSource>(
      () => ReminderRemoteDataSourceImpl(getIt<AppServiceClient>()),
    );
  }
  if (!getIt.isRegistered<ReminderRepository>()) {
    getIt.registerLazySingleton<ReminderRepository>(
      () => ReminderRepositoryImpl(
        getIt<ReminderRemoteDataSource>(),
        getIt<NetworkInfo>(),
      ),
    );
  }
  if (!getIt.isRegistered<GetTodayRemindersUseCase>()) {
    getIt.registerLazySingleton<GetTodayRemindersUseCase>(
      () => GetTodayRemindersUseCase(getIt<ReminderRepository>()),
    );
  }
  if (!getIt.isRegistered<MarkReminderSentUseCase>()) {
    getIt.registerLazySingleton<MarkReminderSentUseCase>(
      () => MarkReminderSentUseCase(getIt<ReminderRepository>()),
    );
  }
  if (!getIt.isRegistered<SkipReminderUseCase>()) {
    getIt.registerLazySingleton<SkipReminderUseCase>(
      () => SkipReminderUseCase(getIt<ReminderRepository>()),
    );
  }
  if (!getIt.isRegistered<GetResultsReportUseCase>()) {
    getIt.registerLazySingleton<GetResultsReportUseCase>(
      () => GetResultsReportUseCase(getIt<ReminderRepository>()),
    );
  }
  if (!getIt.isRegistered<GetReminderSettingsUseCase>()) {
    getIt.registerLazySingleton<GetReminderSettingsUseCase>(
      () => GetReminderSettingsUseCase(getIt<ReminderRepository>()),
    );
  }
  if (!getIt.isRegistered<GetMonthlyResultsReportUseCase>()) {
    getIt.registerLazySingleton<GetMonthlyResultsReportUseCase>(
      () => GetMonthlyResultsReportUseCase(getIt<ReminderRepository>()),
    );
  }
  if (!getIt.isRegistered<ReminderSettingsLocalDataSource>()) {
    getIt.registerLazySingleton<ReminderSettingsLocalDataSource>(
      () => ReminderSettingsLocalDataSource(prefs),
    );
  }
  if (!getIt.isRegistered<RemindersCubit>()) {
    getIt.registerLazySingleton<RemindersCubit>(
      () => RemindersCubit(
        getIt<GetTodayRemindersUseCase>(),
        getIt<MarkReminderSentUseCase>(),
        getIt<SkipReminderUseCase>(),
        getIt<GetResultsReportUseCase>(),
      ),
    );
  }
  if (!getIt.isRegistered<ReminderSettingsCubit>()) {
    getIt.registerLazySingleton<ReminderSettingsCubit>(
      () => ReminderSettingsCubit(
        getIt<GetReminderSettingsUseCase>(),
        getIt<ReminderSettingsLocalDataSource>(),
      ),
    );
  }
  if (!getIt.isRegistered<MonthlyResultsCubit>()) {
    getIt.registerLazySingleton<MonthlyResultsCubit>(
      () => MonthlyResultsCubit(getIt<GetMonthlyResultsReportUseCase>()),
    );
  }
  if (!getIt.isRegistered<SetWhatsAppOptInContactUseCase>()) {
    getIt.registerLazySingleton<SetWhatsAppOptInContactUseCase>(
      () => SetWhatsAppOptInContactUseCase(getIt<ContactRepository>()),
    );
  }
  // ContactProfileCubit بقى عنده اعتماد رابع (موافقة واتساب) —
  // نعيد تسجيله لحد ما di.config.dart يتولّد من جديد.
  if (getIt.isRegistered<ContactProfileCubit>()) {
    await getIt.unregister<ContactProfileCubit>();
  }
  getIt.registerFactory<ContactProfileCubit>(
    () => ContactProfileCubit(
      getIt<GetContactProfileUseCase>(),
      getIt<ToggleVipContactUseCase>(),
      getIt<DeleteContactUseCase>(),
      getIt<SetWhatsAppOptInContactUseCase>(),
    ),
  );
}
