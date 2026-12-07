import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/onboarding_model/onboarding_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'onboarding_state.freezed.dart';

@freezed
abstract class OnBoardingState with _$OnBoardingState {
  const factory OnBoardingState({
    FlowState? flowState,
    @Default(0) int currentIndex,
    @Default(<SliderObject>[]) List<SliderObject> sliders,
    @Default(false) bool isLast,
    @Default(false) bool completed,
  }) = _OnBoardingState;
}
