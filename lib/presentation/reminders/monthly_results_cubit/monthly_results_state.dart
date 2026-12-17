import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'monthly_results_state.freezed.dart';

@freezed
abstract class MonthlyResultsState with _$MonthlyResultsState {
  const factory MonthlyResultsState({
    FlowState? flowState,
    MonthlyResultsReport? data,
    @Default(0) int year,
    @Default(0) int month,
  }) = _MonthlyResultsState;
}
