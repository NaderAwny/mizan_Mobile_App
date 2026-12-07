import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/send_otp/cubit/send_otp_cubit/send_otp_cubit.dart';
import 'package:mizan/presentation/send_otp/cubit/send_otp_state.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Countdown Timer Widget — reads secondsLeft from BlocBuilder
// ─────────────────────────────────────────────────────────────────────────────
class CountdownTimerWidget extends StatelessWidget {
  const CountdownTimerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SendOtpCubit, SendOtpState>(
      buildWhen: (SendOtpState p, SendOtpState c) =>
          p.secondsLeft != c.secondsLeft,
      builder: (BuildContext context, SendOtpState state) {
        final int seconds = state.secondsLeft;
        final bool isRunning = seconds > 0;
        final bool isUrgent = seconds <= 10 && isRunning;

        // Color shifts to red in the last 10 seconds!
        final Color activeColor = isUrgent
            ? ColorManager.errorRedVariant
            : (isRunning ? ColorManager.textTertiary : ColorManager.primary);

        final String minutes = (seconds ~/ 60).toString().padLeft(2, '0');
        final String secs = (seconds % 60).toString().padLeft(2, '0');
        final String formattedTime = '$minutes:$secs';

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            AnimatedDefaultTextStyle(
              duration: AppDuration.d300,
              style: getBoldStyle(color: activeColor, fontSize: FontSize.s13),
              child: Text(
                isRunning
                    ? 'إعادة الإرسال خلال $formattedTime'
                    : AppStrings.countdownTimerWidgetText1,
              ),
            ),
            SizedBox(width: AppSize.s8.w),
            AnimatedContainer(
              duration: AppDuration.d300,
              child: Icon(
                Icons.timer_outlined,
                size: AppSize.s16.r,
                color: activeColor,
              ),
            ),
          ],
        );
      },
    );
  }
}
