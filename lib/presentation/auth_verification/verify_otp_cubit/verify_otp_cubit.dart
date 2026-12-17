import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/utils/app_logger.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/auth_session_model/auth_session_model.dart';
import 'package:mizan/domain/use_case/auth/verify_otp_use_case.dart';
import 'package:mizan/presentation/auth_verification/verify_otp_cubit/verify_otp_state.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class VerifyOtpCubit extends Cubit<VerifyOtpState> {
  final VerifyOtpUseCase _usecase;
  VerifyOtpCubit(this._usecase) : super(const VerifyOtpState());

  Future<void> verify({required String email, required String code}) async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.verifyOtpCubitText1,
          message: AppStrings.verifyOtpCubitText2,
        ),
      ),
    );
    (await _usecase.execute(VerifyOtpInput(email, code))).fold(
      (Failure failure) {
        if (isClosed) return;
        AppLogger.e('verifyOtp failure', error: failure.message);
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.verifyOtpCubitText3,
            ),
          ),
        );
      },
      (AuthSession session) {
        if (isClosed) return;
        emit(state.copyWith(data: session, flowState: const ContentState()));
      },
    );
  }
}
