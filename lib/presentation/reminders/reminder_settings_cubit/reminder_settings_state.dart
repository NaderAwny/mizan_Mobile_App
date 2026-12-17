import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'reminder_settings_state.freezed.dart';

@freezed
abstract class ReminderSettingsState with _$ReminderSettingsState {
  const factory ReminderSettingsState({
    FlowState? flowState,
    ReminderSettings? settings,

    /// تفضيل المستخدم المحلي — اليدوي المجاني هو الافتراضي
    @Default('manual') String selectedMode,

    /// هل قدرنا نأكد حالة التفعيل من السيرفر؟
    @Default(false) bool serverStatusKnown,
  }) = _ReminderSettingsState;

  const ReminderSettingsState._();

  /// التلقائي شغال فعلياً بس لو السيرفر مهيأ ومفعّل والمستخدم اختاره
  bool get isAutomaticActive =>
      selectedMode == 'automatic' &&
      (settings?.isAutomaticAvailable ?? false);
}
