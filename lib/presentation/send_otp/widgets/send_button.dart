import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/send_otp/cubit/send_otp_cubit/send_otp_cubit.dart';
import 'package:mizan/presentation/send_otp/cubit/send_otp_state.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Send Button — reads EVERYTHING it needs from the Cubit state itself.
// buildWhen covers every field used: secondsLeft, isAllValid, loading flag.
// ─────────────────────────────────────────────────────────────────────────────
class SendButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SendButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SendOtpCubit, SendOtpState>(
      buildWhen: (SendOtpState p, SendOtpState c) =>
          p.secondsLeft != c.secondsLeft ||
          p.isAllValid != c.isAllValid ||
          (p.flowState is LoadingState) != (c.flowState is LoadingState),
      builder: (BuildContext context, SendOtpState state) {
        final int seconds = state.secondsLeft;
        final bool isTimerActive = seconds > 0;
        final bool isLoading = state.flowState is LoadingState;
        // Button enabled ONLY if email valid, timer finished (0), and not loading
        final bool isEnabled = state.isAllValid && !isTimerActive && !isLoading;

        return AnimatedOpacity(
          duration: AppDuration.d300,
          opacity: isEnabled ? 1.0 : 0.5,
          child: SizedBox(
            width: double.infinity,
            height: AppSize.s52.h,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: isEnabled ? ColorManager.primaryGradient : null,
                color: isEnabled ? null : ColorManager.surfaceVariant,
                borderRadius: BorderRadius.circular(AppRadius.r16.r),
                boxShadow: isEnabled
                    ? const <BoxShadow>[AppShadows.fabShadow]
                    : null,
              ),
              child: ElevatedButton(
                onPressed: isEnabled ? onPressed : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.transparent,
                  shadowColor: ColorManager.transparent,
                  foregroundColor: ColorManager.white,
                  disabledForegroundColor: ColorManager.textTertiary,
                  disabledBackgroundColor: ColorManager.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r16.r),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      isTimerActive
                          ? 'إرسال الرمز (${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')})'
                          : AppStrings.sendButtonText1,
                      style: getExtraBoldStyle(
                        color: isEnabled
                            ? ColorManager.white
                            : ColorManager.textTertiary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
