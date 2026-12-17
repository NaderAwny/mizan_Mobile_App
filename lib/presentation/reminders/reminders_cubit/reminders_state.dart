import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'reminders_state.freezed.dart';

@freezed
abstract class RemindersState with _$RemindersState {
  const factory RemindersState({
    FlowState? flowState,
    List<ReminderQueueItem>? data,
    ResultsReport? results,
    @Default('month') String resultsPeriod,
    @Default(<String>{}) Set<String> processingIds,
  }) = _RemindersState;
}
