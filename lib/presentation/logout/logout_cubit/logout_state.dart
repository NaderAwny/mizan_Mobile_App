import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'logout_state.freezed.dart';

@freezed
abstract class LogoutState with _$LogoutState {
  const factory LogoutState({
    FlowState? flowState,
    bool? isLoggedOut,
  }) = _LogoutState;
}
