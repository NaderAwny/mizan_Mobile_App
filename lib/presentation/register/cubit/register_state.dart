import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'register_state.freezed.dart';

@freezed
abstract class RegisterState with _$RegisterState {
  const factory RegisterState({
    FlowState? flowState,
    @Default('') String email,
    @Default('') String lastName,
    @Default('') String firstName,
    @Default(false) bool isEmailValid,
    @Default(false) bool isLastNameValid,
    @Default(false) bool isFirstNameValid,
    @Default(false) bool isAllValid,
    @Default(false) bool registerSuccess,
    @Default(false) bool firstNameTouched,
    @Default(false) bool lastNameTouched,
    @Default(false) bool emailTouched,
  }) = _RegisterState;
}
