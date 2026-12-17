import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Verify Primary Button ("تأكيد ومتابعة ←")
// ─────────────────────────────────────────────────────────────────────────────
class VerifyButton extends StatelessWidget {
  final bool isComplete;
  final bool isLoading;
  final VoidCallback onPressed;

  const VerifyButton({
    super.key,
    required this.isComplete,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = isComplete && !isLoading;

    return SizedBox(
      width: double.infinity,
      height: AppSize.s52.h,
      child: AnimatedContainer(
        duration: AppDuration.d300,
        decoration: BoxDecoration(
          gradient: isEnabled ? ColorManager.primaryGradient : null,
          color: isEnabled ? null : ColorManager.border,
          borderRadius: BorderRadius.circular(AppRadius.r14.r),
          boxShadow: isEnabled ? const <BoxShadow>[AppShadows.fabShadow] : null,
        ),
        child: ElevatedButton(
          onPressed: isEnabled ? onPressed : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: ColorManager.transparent,
            shadowColor: ColorManager.transparent,
            foregroundColor: ColorManager.white,
            disabledForegroundColor: ColorManager.textTertiary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
            ),
            padding: EdgeInsets.zero,
          ),
          child: isLoading
              ? SizedBox(
                  width: AppSize.s22.r,
                  height: AppSize.s22.r,
                  child: const CircularProgressIndicator(
                    strokeWidth: AppSize.s2_2,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      ColorManager.white,
                    ),
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      AppStrings.confirmAndContinue,
                      style: getBoldStyle(
                        color: isEnabled
                            ? ColorManager.white
                            : ColorManager.textTertiary,
                        fontSize: FontSize.s15,
                      ),
                    ),
                    SizedBox(width: AppSize.s8.w),
                    Icon(
                      Icons.arrow_back_rounded,
                      color: isEnabled
                          ? ColorManager.white
                          : ColorManager.textTertiary,
                      size: AppSize.s18.r,
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
