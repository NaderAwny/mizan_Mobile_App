import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/data/local/reminder_settings_local_data_source.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/request/contact_request/contact_request.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/repository/contact/contact_repository.dart';
import 'package:mizan/domain/repository/reminder/reminder_repository.dart';
import 'package:mizan/domain/use_case/contact/set_whatsapp_opt_in_contact_use_case.dart';
import 'package:mizan/domain/use_case/reminder/get_monthly_results_report_use_case.dart';
import 'package:mizan/domain/use_case/reminder/get_reminder_settings_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/monthly_results_cubit/monthly_results_cubit.dart';
import 'package:mizan/presentation/reminders/reminder_settings_cubit/reminder_settings_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeReminderRepository implements ReminderRepository {
  ReminderSettings settings = const ReminderSettings();
  bool settingsFails = false;
  MonthlyResultsReport monthly = const MonthlyResultsReport(
    year: 2026,
    month: 12,
    remindersSent: 42,
    installmentsPaidAfterReminder: 10,
    collectedAfterReminder: 18300,
    overdueCount: 5,
    overdueAmount: 2500,
    suggestedFee: 549,
  );

  @override
  Future<Either<Failure, ReminderSettings>> getReminderSettings() async {
    if (settingsFails) {
      return Left(Failure(ApiInternalStatus.FAILURE, 'not configured'));
    }
    return Right(settings);
  }

  @override
  Future<Either<Failure, MonthlyResultsReport>> getMonthlyResultsReport(
    int year,
    int month,
  ) async => Right(monthly.copyWith(year: year, month: month));

  @override
  Future<Either<Failure, List<ReminderQueueItem>>> getTodayQueue() async =>
      const Right(<ReminderQueueItem>[]);

  @override
  Future<Either<Failure, void>> markReminderSent(String id) async =>
      const Right(null);

  @override
  Future<Either<Failure, void>> skipReminder(
    String id, {
    String? reason,
  }) async => const Right(null);

  @override
  Future<Either<Failure, ResultsReport>> getResultsReport(
    String period,
  ) async => const Right(ResultsReport());
}

class FakeContactRepository implements ContactRepository {
  String? lastOptInId;
  bool? lastOptIn;

  @override
  Future<Either<Failure, Contact>> setWhatsAppOptIn(
    String id,
    bool optIn,
  ) async {
    lastOptInId = id;
    lastOptIn = optIn;
    return Right(Contact(id: id, whatsAppOptIn: optIn));
  }

  @override
  Future<Either<Failure, Contact>> createContact(
    CreateContactRequest createContactRequest,
  ) async => const Right(Contact());

  @override
  Future<Either<Failure, ContactsPage>> getContacts(
    GetContactsRequest getContactsRequest,
  ) async => const Right(ContactsPage());

  @override
  Future<Either<Failure, ContactsPage>> getVipContacts(
    GetVipContactsRequest getVipContactsRequest,
  ) async => const Right(ContactsPage());

  @override
  Future<Either<Failure, Contact>> getContactById(String id) async =>
      const Right(Contact());

  @override
  Future<Either<Failure, Contact>> toggleVip(String id) async =>
      const Right(Contact());

  @override
  Future<Either<Failure, ContactProfile>> getContactProfile(String id) async =>
      const Right(ContactProfile());

  @override
  Future<Either<Failure, Contact>> updateContact(
    UpdateContactRequest updateContactRequest,
  ) async => const Right(Contact());

  @override
  Future<Either<Failure, void>> deleteContact(String id) async =>
      const Right(null);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ReminderSettingsCubit', () {
    late FakeReminderRepository repository;
    late ReminderSettingsLocalDataSource local;

    setUp(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      local = ReminderSettingsLocalDataSource(prefs);
      repository = FakeReminderRepository();
    });

    test('manual is default and automatic stays locked', () async {
      final ReminderSettingsCubit cubit = ReminderSettingsCubit(
        GetReminderSettingsUseCase(repository),
        local,
      );
      await cubit.load();
      expect(cubit.state.selectedMode, 'manual');
      expect(cubit.state.isAutomaticActive, isFalse);

      await cubit.selectMode('automatic');
      expect(cubit.state.selectedMode, 'manual');
      await cubit.close();
    });

    test('server failure keeps manual without promising automatic', () async {
      repository.settingsFails = true;
      final ReminderSettingsCubit cubit = ReminderSettingsCubit(
        GetReminderSettingsUseCase(repository),
        local,
      );
      await cubit.load();
      expect(cubit.state.selectedMode, 'manual');
      expect(cubit.state.serverStatusKnown, isFalse);
      expect(cubit.state.flowState, isA<ContentState>());
      await cubit.close();
    });

    test('automatic selectable only when server configured', () async {
      repository.settings = const ReminderSettings(
        mode: 'automatic',
        autoSendEnabled: true,
        whatsAppApiConfigured: true,
      );
      final ReminderSettingsCubit cubit = ReminderSettingsCubit(
        GetReminderSettingsUseCase(repository),
        local,
      );
      await cubit.load();
      await cubit.selectMode('automatic');
      expect(cubit.state.selectedMode, 'automatic');
      expect(cubit.state.isAutomaticActive, isTrue);
      expect(local.getMode(), 'automatic');
      await cubit.close();
    });
  });

  group('MonthlyResultsCubit', () {
    test('loads monthly report for selected month', () async {
      final FakeReminderRepository repository = FakeReminderRepository();
      final MonthlyResultsCubit cubit = MonthlyResultsCubit(
        GetMonthlyResultsReportUseCase(repository),
      );
      await cubit.load(year: 2026, month: 11);
      expect(cubit.state.year, 2026);
      expect(cubit.state.month, 11);
      expect(cubit.state.data?.collectedAfterReminder, 18300);
      expect(cubit.state.data?.suggestedFee, 549);
      expect(cubit.state.flowState, isA<ContentState>());
      await cubit.close();
    });

    test('empty month shows empty state', () async {
      final FakeReminderRepository repository = FakeReminderRepository()
        ..monthly = const MonthlyResultsReport(year: 2026, month: 12);
      final MonthlyResultsCubit cubit = MonthlyResultsCubit(
        GetMonthlyResultsReportUseCase(repository),
      );
      await cubit.load(year: 2026, month: 12);
      expect(cubit.state.flowState, isA<EmptyState>());
      await cubit.close();
    });
  });

  group('SetWhatsAppOptInContactUseCase', () {
    test('passes id and opt-in to repository', () async {
      final FakeContactRepository repository = FakeContactRepository();
      final SetWhatsAppOptInContactUseCase useCase =
          SetWhatsAppOptInContactUseCase(repository);
      final Either<Failure, Contact> result = await useCase.execute(
        const SetWhatsAppOptInParams(id: 'contact-1', optIn: true),
      );
      expect(result.isRight(), isTrue);
      expect(repository.lastOptInId, 'contact-1');
      expect(repository.lastOptIn, isTrue);
    });
  });
}
