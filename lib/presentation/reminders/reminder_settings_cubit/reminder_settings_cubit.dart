import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/local/reminder_settings_local_data_source.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/use_case/reminder/get_reminder_settings_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/reminder_settings_cubit/reminder_settings_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class ReminderSettingsCubit extends Cubit<ReminderSettingsState> {
  final GetReminderSettingsUseCase _getReminderSettingsUseCase;
  final ReminderSettingsLocalDataSource _localDataSource;

  ReminderSettingsCubit(
    this._getReminderSettingsUseCase,
    this._localDataSource,
  ) : super(const ReminderSettingsState());

  Future<void> load() async {
    if (isClosed) return;
    final String localMode = _localDataSource.getMode();
    emit(
      state.copyWith(
        selectedMode: localMode,
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.reminderSettingsTitle,
        ),
      ),
    );

    final Either<Failure, ReminderSettings> result =
        await _getReminderSettingsUseCase.execute(null);
    if (isClosed) return;

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        // السيرفر لسه ما فعّلش/ما ردش — اليدوي المجاني هو الشغال،
        // وما نوعدش بإرسال تلقائي.
        emit(
          state.copyWith(
            settings: const ReminderSettings(),
            selectedMode: 'manual',
            serverStatusKnown: false,
            flowState: const ContentState(),
          ),
        );
      },
      (ReminderSettings settings) {
        if (isClosed) return;
        // لو التلقائي مش متاح من السيرفر، الاختيار يرجع لليدوي
        final String effectiveMode =
            (localMode == 'automatic' && settings.isAutomaticAvailable)
            ? 'automatic'
            : 'manual';
        emit(
          state.copyWith(
            settings: settings,
            selectedMode: effectiveMode,
            serverStatusKnown: true,
            flowState: const ContentState(),
          ),
        );
      },
    );
  }

  /// اختيار الوضع تفضيل محلي بس؛ ما بيفعّلش أي إرسال من السيرفر.
  /// التلقائي ما يتختارش غير لو الباك إند مهيأ ومفعّله.
  Future<void> selectMode(String mode) async {
    if (isClosed) return;
    if (mode == 'automatic' &&
        !(state.settings?.isAutomaticAvailable ?? false)) {
      return;
    }
    emit(state.copyWith(selectedMode: mode));
    await _localDataSource.setMode(mode);
  }
}
