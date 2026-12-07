import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/use_case/auth/logout_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/logout/logout_cubit/logout_state.dart';

@injectable
class LogoutCubit extends Cubit<LogoutState> {
  final LogoutUseCase _usecase;
  LogoutCubit(this._usecase) : super(const LogoutState());

  Future<void> logout() async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
        ),
      ),
    );
    (await _usecase.execute(null)).fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
            ),
          ),
        );
      },
      (_) {
        if (isClosed) return;
        emit(
          state.copyWith(isLoggedOut: true, flowState: const ContentState()),
        );
      },
    );
  }
}
