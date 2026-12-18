// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:flutter_tts/flutter_tts.dart' as _i999;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker/internet_connection_checker.dart'
    as _i973;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../data/data_source/assistant/assistant_remote_data_source.dart'
    as _i104;
import '../../data/data_source/auth/auth_remote_data_source.dart' as _i573;
import '../../data/data_source/auth/register_remote_data_source.dart' as _i105;
import '../../data/data_source/auth/send_otp_remote_data_source.dart' as _i523;
import '../../data/data_source/contact/contact_remote_data_source.dart'
    as _i430;
import '../../data/data_source/installment/installment_remote_data_source.dart'
    as _i685;
import '../../data/data_source/notification/device_remote_data_source.dart'
    as _i932;
import '../../data/data_source/notification/notification_remote_data_source.dart'
    as _i845;
import '../../data/data_source/profile/get_profile_data_source.dart' as _i446;
import '../../data/data_source/statistic/statistics_remote_data_source.dart'
    as _i843;
import '../../data/data_source/transaction/get_list_transaction_remote_data_source.dart'
    as _i150;
import '../../data/data_source/transaction/transaction_remote_data_source.dart'
    as _i637;
import '../../data/data_source/voice_note/voice_note_remote_data_source.dart'
    as _i1045;
import '../../data/local/onboarding_local_data_source.dart' as _i555;
import '../../data/local/secure_token_local_data_source.dart' as _i774;
import '../../data/local/shared_prefs_onboarding_data_source.dart' as _i1053;
import '../../data/local/token_local_data_source.dart' as _i832;
import '../../data/network/app_api.dart' as _i208;
import '../../data/network/dio_client.dart' as _i701;
import '../../data/network/network_info.dart' as _i434;
import '../../data/repository_impl/assistant/assistant_repository_impl.dart'
    as _i413;
import '../../data/repository_impl/auth/auth_repository_impl.dart' as _i747;
import '../../data/repository_impl/auth/register_repository_impl.dart' as _i651;
import '../../data/repository_impl/auth/send_otp_repository_impl.dart' as _i920;
import '../../data/repository_impl/contact/contact_repository_impl.dart'
    as _i326;
import '../../data/repository_impl/installment/installment_repository_impl.dart'
    as _i1049;
import '../../data/repository_impl/notification/device_repository_impl.dart'
    as _i949;
import '../../data/repository_impl/notification/notification_repository_impl.dart'
    as _i69;
import '../../data/repository_impl/profile/get_profile_repository_impl.dart'
    as _i496;
import '../../data/repository_impl/statistic/statistics_repository_impl.dart'
    as _i241;
import '../../data/repository_impl/transaction/get_list_transaction_repository_impl.dart'
    as _i1037;
import '../../data/repository_impl/transaction/transaction_repository_impl.dart'
    as _i723;
import '../../data/repository_impl/voice_note/voice_note_repository_impl.dart'
    as _i675;
import '../../domain/repository/assistant/assistant_repository.dart' as _i223;
import '../../domain/repository/auth/auth_repository.dart' as _i912;
import '../../domain/repository/auth/register_repository.dart' as _i32;
import '../../domain/repository/auth/send_otp_repository.dart' as _i124;
import '../../domain/repository/contact/contact_repository.dart' as _i726;
import '../../domain/repository/installment/installment_repository.dart'
    as _i280;
import '../../domain/repository/notification/device_repository.dart' as _i918;
import '../../domain/repository/notification/notification_repository.dart'
    as _i480;
import '../../domain/repository/profile/get_profile_repository.dart' as _i149;
import '../../domain/repository/statistic/statistics_repository.dart' as _i390;
import '../../domain/repository/transaction/get_list_transaction_repository.dart'
    as _i280;
import '../../domain/repository/transaction/transaction_repository.dart'
    as _i578;
import '../../domain/repository/voice_note/voice_note_repository.dart' as _i364;
import '../../domain/use_case/assistant/cancel_assistant_action_use_case.dart'
    as _i917;
import '../../domain/use_case/assistant/confirm_assistant_action_use_case.dart'
    as _i333;
import '../../domain/use_case/assistant/end_assistant_session_use_case.dart'
    as _i308;
import '../../domain/use_case/assistant/send_assistant_command_use_case.dart'
    as _i13;
import '../../domain/use_case/assistant/start_assistant_session_use_case.dart'
    as _i813;
import '../../domain/use_case/auth/logout_use_case.dart' as _i755;
import '../../domain/use_case/auth/register_use_case.dart' as _i1020;
import '../../domain/use_case/auth/select_user_type_use_case.dart' as _i782;
import '../../domain/use_case/auth/send_otp_use_case.dart' as _i1050;
import '../../domain/use_case/auth/verify_otp_use_case.dart' as _i895;
import '../../domain/use_case/contact/create_contact_use_case.dart' as _i495;
import '../../domain/use_case/contact/delete_contact_use_case.dart' as _i496;
import '../../domain/use_case/contact/get_contact_by_id_use_case.dart' as _i558;
import '../../domain/use_case/contact/get_contact_profile_use_case.dart'
    as _i782;
import '../../domain/use_case/contact/get_contacts_use_case.dart' as _i85;
import '../../domain/use_case/contact/get_vip_contacts_use_case.dart' as _i910;
import '../../domain/use_case/contact/toggle_vip_contact_use_case.dart'
    as _i845;
import '../../domain/use_case/contact/update_contact_use_case.dart' as _i547;
import '../../domain/use_case/installment/get_installments_dashboard_use_case.dart'
    as _i520;
import '../../domain/use_case/installment/get_installments_history_use_case.dart'
    as _i1056;
import '../../domain/use_case/installment/pay_installment_use_case.dart'
    as _i962;
import '../../domain/use_case/notification/get_notifications_use_case.dart'
    as _i97;
import '../../domain/use_case/notification/mark_all_notifications_read_use_case.dart'
    as _i530;
import '../../domain/use_case/notification/mark_notification_read_use_case.dart'
    as _i420;
import '../../domain/use_case/notification/register_device_use_case.dart'
    as _i354;
import '../../domain/use_case/notification/run_reminders_scan_use_case.dart'
    as _i861;
import '../../domain/use_case/notification/unregister_device_use_case.dart'
    as _i328;
import '../../domain/use_case/profile/get_profile_use_case.dart' as _i840;
import '../../domain/use_case/statistic/get_daily_statistics.dart' as _i303;
import '../../domain/use_case/statistic/get_statistics_use_case.dart' as _i102;
import '../../domain/use_case/statistic/monthly_statistics_use_case.dart'
    as _i890;
import '../../domain/use_case/transaction/create_transaction_use_case.dart'
    as _i295;
import '../../domain/use_case/transaction/delete_transaction_use_case.dart'
    as _i35;
import '../../domain/use_case/transaction/get_list_transaction_use_case.dart'
    as _i254;
import '../../domain/use_case/transaction/get_transaction_by_id_use_case.dart'
    as _i921;
import '../../domain/use_case/voice_note/create_voice_note_use_case.dart'
    as _i334;
import '../../domain/use_case/voice_note/delete_voice_note_use_case.dart'
    as _i920;
import '../../domain/use_case/voice_note/get_list_voice_notes_use_case.dart'
    as _i558;
import '../../domain/use_case/voice_note/get_voice_note_by_id_use_case.dart'
    as _i55;
import '../../domain/use_case/voice_note/get_voice_notes_summary_use_case.dart'
    as _i104;
import '../../presentation/assistant/assistant_chat_cubit/assistant_chat_cubit.dart'
    as _i290;
import '../../presentation/assistant/assistant_voice_cubit/assistant_voice_cubit.dart'
    as _i837;
import '../../presentation/assistant/ux/comparison_fetcher.dart' as _i644;
import '../../presentation/auth_verification/verify_otp_cubit/verify_otp_cubit.dart'
    as _i409;
import '../../presentation/customers/contact_form_cubit/contact_form_cubit.dart'
    as _i200;
import '../../presentation/customers/contact_profile_cubit/contact_profile_cubit.dart'
    as _i117;
import '../../presentation/customers/contacts_cubit/contacts_cubit.dart'
    as _i27;
import '../../presentation/get_profile/cubit/get_profile_cubit.dart' as _i28;
import '../../presentation/installments/installments_dashboard/installments_dashboard_cubit.dart'
    as _i145;
import '../../presentation/installments/installments_history/installments_history_cubit.dart'
    as _i701;
import '../../presentation/logout/logout_cubit/logout_cubit.dart' as _i273;
import '../../presentation/notifications/notifications_cubit/notifications_cubit.dart'
    as _i43;
import '../../presentation/notifications/run_reminders_scan/run_reminders_scan_cubit.dart'
    as _i1044;
import '../../presentation/onboarding/cubit/onboarding_cubit.dart' as _i657;
import '../../presentation/register/cubit/register_cubit.dart' as _i849;
import '../../presentation/select_user_type/select_user_type_cubit/select_user_type_cubit.dart'
    as _i619;
import '../../presentation/send_otp/cubit/send_otp_cubit/send_otp_cubit.dart'
    as _i530;
import '../../presentation/splash/splash_cubit/splash_cubit.dart' as _i267;
import '../../presentation/statistics/cubit/statistics_cubit.dart' as _i143;
import '../../presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart'
    as _i459;
import '../../presentation/transactions/get_transaction_by_id/get_transaction_by_id_cubit.dart'
    as _i226;
import '../../presentation/transactions/pay_installment/pay_installment_cubit.dart'
    as _i827;
import '../../presentation/transactions/transaction_form_cubit/transaction_form_cubit.dart'
    as _i64;
import '../../presentation/voice_note/create_voice_note_cubit/create_voice_note_cubit.dart'
    as _i963;
import '../../presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_cubit.dart'
    as _i749;
import '../../presentation/voice_note/get_voice_note_cubit/get_voice_note_cubit.dart'
    as _i65;
import '../../presentation/voice_note/voice_notes_summary_cubit/voice_notes_summary_cubit.dart'
    as _i451;
import '../services/assistant_audio_service.dart' as _i687;
import '../services/data_refresh_manager.dart' as _i241;
import '../services/domain_text_normalizer.dart' as _i889;
import '../services/notification_service.dart' as _i941;
import '../services/session_manager.dart' as _i118;
import '../services/speech_recognition_service.dart' as _i127;
import 'app_module.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.lazySingleton<_i973.InternetConnectionChecker>(
      () => appModule.internetConnectionChecker,
    );
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => appModule.provideSecureStorage,
    );
    gh.lazySingleton<_i999.FlutterTts>(() => appModule.flutterTts);
    gh.lazySingleton<_i241.DataRefreshManager>(
      () => _i241.DataRefreshManager(),
    );
    gh.lazySingleton<_i118.SessionManager>(() => _i118.SessionManager());
    gh.lazySingleton<_i832.TokenLocalDataSource>(
      () => _i774.SecureTokenLocalDataSource(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i701.DioFactory>(
      () => _i701.DioFactory(
        gh<_i832.TokenLocalDataSource>(),
        gh<_i118.SessionManager>(),
      ),
    );
    gh.factory<_i657.OnBoardingCubit>(
      () => _i657.OnBoardingCubit(gh<_i555.OnboardingLocalDataSource>()),
    );
    gh.lazySingleton<_i434.NetworkInfo>(
      () => _i434.NetworkInfoImpl(gh<_i973.InternetConnectionChecker>()),
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(gh<_i701.DioFactory>()));
    gh.lazySingleton<_i127.SpeechRecognitionService>(
      () => _i127.SpeechRecognitionServiceImpl(),
    );
    gh.lazySingleton<_i687.AssistantAudioService>(
      () => _i687.AssistantAudioServiceImpl(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i555.OnboardingLocalDataSource>(
      () =>
          _i1053.SharedPrefsOnboardingDataSource(gh<_i460.SharedPreferences>()),
    );
    gh.factory<_i837.AssistantVoiceCubit>(
      () => _i837.AssistantVoiceCubit(
        gh<_i127.SpeechRecognitionService>(),
        audioService: gh<_i687.AssistantAudioService>(),
        normalizer: gh<_i889.DomainTextNormalizer>(),
      ),
    );
    gh.lazySingleton<_i208.AppServiceClient>(
      () => appModule.appServiceClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i105.RegisterRemoteDataSource>(
      () => _i105.RegisterRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i430.ContactRemoteDataSource>(
      () => _i430.ContactRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i637.TransactionRemoteDataSource>(
      () => _i637.TransactionRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i843.StatisticsRemoteDataSource>(
      () => _i843.StatisticsRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i446.GetProfileDataSource>(
      () => _i446.GetProfileDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i32.RegisterRepository>(
      () => _i651.RegisterRepositoryImpl(
        gh<_i105.RegisterRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i523.SendOtpRemoteDataSource>(
      () => _i523.SendOtpRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i932.DeviceRemoteDataSource>(
      () => _i932.DeviceRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.factory<_i1020.RegisterUseCase>(
      () => _i1020.RegisterUseCase(gh<_i32.RegisterRepository>()),
    );
    gh.lazySingleton<_i390.StatisticsRepository>(
      () => _i241.StatisticsRepositoryImpl(
        gh<_i843.StatisticsRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.factory<_i849.RegisterCubit>(
      () => _i849.RegisterCubit(gh<_i1020.RegisterUseCase>()),
    );
    gh.lazySingleton<_i578.TransactionRepository>(
      () => _i723.TransactionRepositoryImpl(
        gh<_i637.TransactionRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i845.NotificationRemoteDataSource>(
      () =>
          _i845.NotificationRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.factory<_i303.DailyStatisticsUseCase>(
      () => _i303.DailyStatisticsUseCase(gh<_i390.StatisticsRepository>()),
    );
    gh.factory<_i102.StatisticsUseCase>(
      () => _i102.StatisticsUseCase(gh<_i390.StatisticsRepository>()),
    );
    gh.factory<_i102.DailyStatisticsUseCase>(
      () => _i102.DailyStatisticsUseCase(gh<_i390.StatisticsRepository>()),
    );
    gh.factory<_i102.MonthlyStatisticsUseCase>(
      () => _i102.MonthlyStatisticsUseCase(gh<_i390.StatisticsRepository>()),
    );
    gh.factory<_i890.MonthlyStatisticsUseCase>(
      () => _i890.MonthlyStatisticsUseCase(gh<_i390.StatisticsRepository>()),
    );
    gh.lazySingleton<_i726.ContactRepository>(
      () => _i326.ContactRepositoryImpl(
        gh<_i430.ContactRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i149.GetProfileRepository>(
      () => _i496.GetProfileRepositoryImpl(
        gh<_i446.GetProfileDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i1045.VoiceNoteRemoteDataSource>(
      () => _i1045.VoiceNoteRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i104.AssistantRemoteDataSource>(
      () => _i104.AssistantRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i685.InstallmentRemoteDataSource>(
      () => _i685.InstallmentRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i573.AuthRemoteDataSource>(
      () => _i573.AuthRemoteDataSourceImpl(gh<_i208.AppServiceClient>()),
    );
    gh.lazySingleton<_i644.ComparisonFetcher>(
      () => _i644.ComparisonFetcher(
        gh<_i303.DailyStatisticsUseCase>(),
        gh<_i890.MonthlyStatisticsUseCase>(),
      ),
    );
    gh.lazySingleton<_i150.GetListTransactionsRemoteDataSource>(
      () => _i150.GetListTransactionsRemoteDataSourceImpl(
        gh<_i208.AppServiceClient>(),
      ),
    );
    gh.lazySingleton<_i124.SendOtpRepository>(
      () => _i920.SendOtpRepositoryImpl(
        gh<_i523.SendOtpRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i918.DeviceRepository>(
      () => _i949.DeviceRepositoryImpl(
        gh<_i932.DeviceRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i280.GetListTransactionsRepository>(
      () => _i1037.GetListTransactionsRepositoryImpl(
        gh<_i150.GetListTransactionsRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.factory<_i295.CreateTransactionUseCase>(
      () => _i295.CreateTransactionUseCase(gh<_i578.TransactionRepository>()),
    );
    gh.factory<_i35.DeleteTransactionUseCase>(
      () => _i35.DeleteTransactionUseCase(gh<_i578.TransactionRepository>()),
    );
    gh.factory<_i921.GetTransactionByIdUseCase>(
      () => _i921.GetTransactionByIdUseCase(gh<_i578.TransactionRepository>()),
    );
    gh.factory<_i354.RegisterDeviceUseCase>(
      () => _i354.RegisterDeviceUseCase(gh<_i918.DeviceRepository>()),
    );
    gh.factory<_i328.UnregisterDeviceUseCase>(
      () => _i328.UnregisterDeviceUseCase(gh<_i918.DeviceRepository>()),
    );
    gh.lazySingleton<_i280.InstallmentRepository>(
      () => _i1049.InstallmentRepositoryImpl(
        gh<_i685.InstallmentRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.factory<_i1050.SendOtpUseCase>(
      () => _i1050.SendOtpUseCase(gh<_i124.SendOtpRepository>()),
    );
    gh.factory<_i495.CreateContactUseCase>(
      () => _i495.CreateContactUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i496.DeleteContactUseCase>(
      () => _i496.DeleteContactUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i558.GetContactByIdUseCase>(
      () => _i558.GetContactByIdUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i782.GetContactProfileUseCase>(
      () => _i782.GetContactProfileUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i85.GetContactsUseCase>(
      () => _i85.GetContactsUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i910.GetVipContactsUseCase>(
      () => _i910.GetVipContactsUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i845.ToggleVipContactUseCase>(
      () => _i845.ToggleVipContactUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i547.UpdateContactUseCase>(
      () => _i547.UpdateContactUseCase(gh<_i726.ContactRepository>()),
    );
    gh.factory<_i254.GetListTransactionsUseCase>(
      () => _i254.GetListTransactionsUseCase(
        gh<_i280.GetListTransactionsRepository>(),
      ),
    );
    gh.factory<_i840.GetProfileUsecase>(
      () => _i840.GetProfileUsecase(gh<_i149.GetProfileRepository>()),
    );
    gh.lazySingleton<_i480.NotificationRepository>(
      () => _i69.NotificationRepositoryImpl(
        gh<_i845.NotificationRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.factory<_i64.TransactionFormCubit>(
      () => _i64.TransactionFormCubit(
        gh<_i295.CreateTransactionUseCase>(),
        gh<_i241.DataRefreshManager>(),
      ),
    );
    gh.factory<_i226.GetTransactionByIdCubit>(
      () => _i226.GetTransactionByIdCubit(
        gh<_i921.GetTransactionByIdUseCase>(),
        gh<_i35.DeleteTransactionUseCase>(),
        gh<_i241.DataRefreshManager>(),
      ),
    );
    gh.factory<_i200.ContactFormCubit>(
      () => _i200.ContactFormCubit(
        gh<_i495.CreateContactUseCase>(),
        gh<_i547.UpdateContactUseCase>(),
      ),
    );
    gh.factory<_i143.StatisticsCubit>(
      () => _i143.StatisticsCubit(
        gh<_i102.StatisticsUseCase>(),
        gh<_i102.DailyStatisticsUseCase>(),
        gh<_i102.MonthlyStatisticsUseCase>(),
        gh<_i241.DataRefreshManager>(),
      ),
    );
    gh.lazySingleton<_i28.GetProfileCubit>(
      () => _i28.GetProfileCubit(gh<_i840.GetProfileUsecase>()),
    );
    gh.factory<_i459.GetListTransactionCubit>(
      () => _i459.GetListTransactionCubit(
        gh<_i254.GetListTransactionsUseCase>(),
        gh<_i241.DataRefreshManager>(),
      ),
    );
    gh.factory<_i97.GetNotificationsUseCase>(
      () => _i97.GetNotificationsUseCase(gh<_i480.NotificationRepository>()),
    );
    gh.factory<_i530.MarkAllNotificationsReadUseCase>(
      () => _i530.MarkAllNotificationsReadUseCase(
        gh<_i480.NotificationRepository>(),
      ),
    );
    gh.factory<_i420.MarkNotificationReadUseCase>(
      () =>
          _i420.MarkNotificationReadUseCase(gh<_i480.NotificationRepository>()),
    );
    gh.factory<_i861.RunRemindersScanUseCase>(
      () => _i861.RunRemindersScanUseCase(gh<_i480.NotificationRepository>()),
    );
    gh.lazySingleton<_i223.AssistantRepository>(
      () => _i413.AssistantRepositoryImpl(
        gh<_i104.AssistantRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.lazySingleton<_i364.VoiceNoteRepository>(
      () => _i675.VoiceNoteRepositoryImpl(
        gh<_i1045.VoiceNoteRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
      ),
    );
    gh.factory<_i520.GetInstallmentsDashboardUseCase>(
      () => _i520.GetInstallmentsDashboardUseCase(
        gh<_i280.InstallmentRepository>(),
      ),
    );
    gh.factory<_i1056.GetInstallmentsHistoryUseCase>(
      () => _i1056.GetInstallmentsHistoryUseCase(
        gh<_i280.InstallmentRepository>(),
      ),
    );
    gh.factory<_i962.PayInstallmentUseCase>(
      () => _i962.PayInstallmentUseCase(gh<_i280.InstallmentRepository>()),
    );
    gh.factory<_i530.SendOtpCubit>(
      () => _i530.SendOtpCubit(gh<_i1050.SendOtpUseCase>()),
    );
    gh.factory<_i27.ContactsCubit>(
      () => _i27.ContactsCubit(
        gh<_i85.GetContactsUseCase>(),
        gh<_i910.GetVipContactsUseCase>(),
        gh<_i845.ToggleVipContactUseCase>(),
        gh<_i496.DeleteContactUseCase>(),
      ),
    );
    gh.lazySingleton<_i941.NotificationService>(
      () => _i941.NotificationService(
        gh<_i832.TokenLocalDataSource>(),
        gh<_i354.RegisterDeviceUseCase>(),
        gh<_i328.UnregisterDeviceUseCase>(),
      ),
    );
    gh.lazySingleton<_i43.NotificationsCubit>(
      () => _i43.NotificationsCubit(
        gh<_i97.GetNotificationsUseCase>(),
        gh<_i420.MarkNotificationReadUseCase>(),
        gh<_i530.MarkAllNotificationsReadUseCase>(),
      ),
    );
    gh.factory<_i117.ContactProfileCubit>(
      () => _i117.ContactProfileCubit(
        gh<_i782.GetContactProfileUseCase>(),
        gh<_i845.ToggleVipContactUseCase>(),
        gh<_i496.DeleteContactUseCase>(),
      ),
    );
    gh.factory<_i145.InstallmentsDashboardCubit>(
      () => _i145.InstallmentsDashboardCubit(
        gh<_i520.GetInstallmentsDashboardUseCase>(),
      ),
    );
    gh.factory<_i827.PayInstallmentCubit>(
      () => _i827.PayInstallmentCubit(
        gh<_i962.PayInstallmentUseCase>(),
        gh<_i241.DataRefreshManager>(),
      ),
    );
    gh.factory<_i701.InstallmentsHistoryCubit>(
      () => _i701.InstallmentsHistoryCubit(
        gh<_i1056.GetInstallmentsHistoryUseCase>(),
      ),
    );
    gh.factory<_i267.SplashCubit>(
      () => _i267.SplashCubit(
        gh<_i832.TokenLocalDataSource>(),
        gh<_i555.OnboardingLocalDataSource>(),
        gh<_i28.GetProfileCubit>(),
        gh<_i941.NotificationService>(),
      ),
    );
    gh.factory<_i1044.RunRemindersScanCubit>(
      () => _i1044.RunRemindersScanCubit(gh<_i861.RunRemindersScanUseCase>()),
    );
    gh.factory<_i334.CreateVoiceNoteUseCase>(
      () => _i334.CreateVoiceNoteUseCase(gh<_i364.VoiceNoteRepository>()),
    );
    gh.factory<_i920.DeleteVoiceNoteUseCase>(
      () => _i920.DeleteVoiceNoteUseCase(gh<_i364.VoiceNoteRepository>()),
    );
    gh.factory<_i558.GetListVoiceNotesUseCase>(
      () => _i558.GetListVoiceNotesUseCase(gh<_i364.VoiceNoteRepository>()),
    );
    gh.factory<_i55.GetVoiceNoteByIdUseCase>(
      () => _i55.GetVoiceNoteByIdUseCase(gh<_i364.VoiceNoteRepository>()),
    );
    gh.factory<_i104.GetVoiceNotesSummaryUseCase>(
      () => _i104.GetVoiceNotesSummaryUseCase(gh<_i364.VoiceNoteRepository>()),
    );
    gh.factory<_i917.CancelAssistantActionUseCase>(
      () => _i917.CancelAssistantActionUseCase(gh<_i223.AssistantRepository>()),
    );
    gh.factory<_i333.ConfirmAssistantActionUseCase>(
      () =>
          _i333.ConfirmAssistantActionUseCase(gh<_i223.AssistantRepository>()),
    );
    gh.factory<_i308.EndAssistantSessionUseCase>(
      () => _i308.EndAssistantSessionUseCase(gh<_i223.AssistantRepository>()),
    );
    gh.factory<_i13.SendAssistantCommandUseCase>(
      () => _i13.SendAssistantCommandUseCase(gh<_i223.AssistantRepository>()),
    );
    gh.factory<_i813.StartAssistantSessionUseCase>(
      () => _i813.StartAssistantSessionUseCase(gh<_i223.AssistantRepository>()),
    );
    gh.factory<_i963.VoiceNoteFormCubit>(
      () => _i963.VoiceNoteFormCubit(gh<_i334.CreateVoiceNoteUseCase>()),
    );
    gh.lazySingleton<_i912.AuthRepository>(
      () => _i747.AuthRepositoryImpl(
        gh<_i573.AuthRemoteDataSource>(),
        gh<_i434.NetworkInfo>(),
        gh<_i832.TokenLocalDataSource>(),
        gh<_i941.NotificationService>(),
      ),
    );
    gh.factory<_i451.VoiceNotesSummaryCubit>(
      () =>
          _i451.VoiceNotesSummaryCubit(gh<_i104.GetVoiceNotesSummaryUseCase>()),
    );
    gh.factory<_i755.LogoutUseCase>(
      () => _i755.LogoutUseCase(gh<_i912.AuthRepository>()),
    );
    gh.factory<_i782.SelectUserTypeUseCase>(
      () => _i782.SelectUserTypeUseCase(gh<_i912.AuthRepository>()),
    );
    gh.factory<_i895.VerifyOtpUseCase>(
      () => _i895.VerifyOtpUseCase(gh<_i912.AuthRepository>()),
    );
    gh.factory<_i749.GetVoiceNoteByIdCubit>(
      () => _i749.GetVoiceNoteByIdCubit(
        gh<_i55.GetVoiceNoteByIdUseCase>(),
        gh<_i920.DeleteVoiceNoteUseCase>(),
      ),
    );
    gh.factory<_i65.GetListVoiceNotesCubit>(
      () => _i65.GetListVoiceNotesCubit(gh<_i558.GetListVoiceNotesUseCase>()),
    );
    gh.factory<_i290.AssistantChatCubit>(
      () => _i290.AssistantChatCubit(
        gh<_i813.StartAssistantSessionUseCase>(),
        gh<_i13.SendAssistantCommandUseCase>(),
        gh<_i333.ConfirmAssistantActionUseCase>(),
        gh<_i917.CancelAssistantActionUseCase>(),
        gh<_i308.EndAssistantSessionUseCase>(),
        gh<_i241.DataRefreshManager>(),
        gh<_i644.ComparisonFetcher>(),
      ),
    );
    gh.factory<_i409.VerifyOtpCubit>(
      () => _i409.VerifyOtpCubit(gh<_i895.VerifyOtpUseCase>()),
    );
    gh.factory<_i619.SelectUserTypeCubit>(
      () => _i619.SelectUserTypeCubit(gh<_i782.SelectUserTypeUseCase>()),
    );
    gh.factory<_i273.LogoutCubit>(
      () => _i273.LogoutCubit(gh<_i755.LogoutUseCase>()),
    );
    return this;
  }
}

class _$AppModule extends _i460.AppModule {}
