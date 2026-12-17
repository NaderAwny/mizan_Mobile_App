import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Register Button
// ─────────────────────────────────────────────────────────────────────────────
class RegisterButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback onPressed;
  const RegisterButton({
    super.key,
    required this.isEnabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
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
            borderRadius: BorderRadius.circular(AppRadius.r14.r),
            boxShadow: isEnabled ? <BoxShadow>[AppShadows.fabShadow] : null,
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
                borderRadius: BorderRadius.circular(AppRadius.r14.r),
              ),
              padding: EdgeInsets.zero,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  AppStrings.registerButtonText1,
                  style: getBoldStyle(
                    color: isEnabled
                        ? ColorManager.white
                        : ColorManager.textTertiary,
                    fontSize: FontSize.s16,
                  ),
                ),
                SizedBox(width: AppSize.s8.w),
                Icon(
                  Icons.arrow_back_rounded,
                  color: isEnabled
                      ? ColorManager.white
                      : ColorManager.textTertiary,
                  size: AppSize.s20.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
