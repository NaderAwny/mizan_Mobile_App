import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Mizan Text Field — reusable, design-system compliant
// ─────────────────────────────────────────────────────────────────────────────
class MizanTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final TextInputType keyboardType;
  final TextDirection textDirection;
  final String prefixIcon;
  final bool showError;
  final bool showSuccess;
  final String? errorText;
  final ValueChanged<String>? onChanged;

  const MizanTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.keyboardType,
    required this.textDirection,
    required this.prefixIcon,
    this.showError = false,
    this.showSuccess = false,
    this.errorText,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final BorderRadius borderRadius = BorderRadius.circular(AppRadius.r14.r);

    Color activeBorderColor = showError
        ? ColorManager.error
        : showSuccess
        ? ColorManager.success
        : ColorManager.border;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        AnimatedContainer(
          duration: AppDuration.d200,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            boxShadow: showSuccess || showError
                ? <BoxShadow>[
                    BoxShadow(
                      color:
                          (showError
                                  ? ColorManager.error
                                  : ColorManager.success)
                              .withAlpha(25),
                      blurRadius: AppSize.s12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            textDirection: textDirection,
            style: getMediumStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s15,
            ),
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hintText,
              hintStyle: getRegularStyle(
                color: ColorManager.textTertiary,
                fontSize: FontSize.s14,
              ),
              filled: true,
              fillColor: showError
                  ? ColorManager.errorContainer
                  : showSuccess
                  ? ColorManager.successContainer.withAlpha(80)
                  : ColorManager.surfaceVariant,
              contentPadding: EdgeInsets.symmetric(
                horizontal: AppPadding.p16.w,
                vertical: AppPadding.p16.h,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: BorderSide(
                  color: activeBorderColor,
                  width: showError || showSuccess ? 1.5 : 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: BorderSide(
                  color: showError ? ColorManager.error : ColorManager.primary,
                  width: AppSize.s1_5,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: const BorderSide(
                  color: ColorManager.error,
                  width: AppSize.s1_5,
                ),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: borderRadius,
                borderSide: const BorderSide(
                  color: ColorManager.error,
                  width: AppSize.s1_5,
                ),
              ),
              prefixIcon: Padding(
                padding: EdgeInsets.all(AppPadding.p12.r),
                child: SvgPicture.asset(
                  prefixIcon,
                  width: AppSize.s18.r,
                  height: AppSize.s18.r,
                  colorFilter: ColorFilter.mode(
                    showError
                        ? ColorManager.error
                        : showSuccess
                        ? ColorManager.success
                        : ColorManager.textSecondary,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              suffixIcon: showSuccess
                  ? Padding(
                      padding: EdgeInsets.all(AppPadding.p12.r),
                      child: SvgPicture.asset(
                        IconAssets.checkCircle,
                        width: AppSize.s18.r,
                        height: AppSize.s18.r,
                        colorFilter: const ColorFilter.mode(
                          ColorManager.success,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : showError
                  ? Padding(
                      padding: EdgeInsets.all(AppPadding.p12.r),
                      child: SvgPicture.asset(
                        IconAssets.xCircle,
                        width: AppSize.s18.r,
                        height: AppSize.s18.r,
                        colorFilter: const ColorFilter.mode(
                          ColorManager.error,
                          BlendMode.srcIn,
                        ),
                      ),
                    )
                  : null,
            ),
          ),
        ),
        // Error message
        AnimatedSize(
          duration: AppDuration.d200,
          curve: Curves.easeOut,
          child: showError && errorText != null
              ? Padding(
                  padding: EdgeInsets.only(
                    top: AppPadding.p6.h,
                    right: AppPadding.p4.w,
                  ),
                  child: Row(
                    children: <Widget>[
                      SvgPicture.asset(
                        IconAssets.alertTriangle,
                        width: AppSize.s12.r,
                        height: AppSize.s12.r,
                        colorFilter: const ColorFilter.mode(
                          ColorManager.error,
                          BlendMode.srcIn,
                        ),
                      ),
                      SizedBox(width: AppSize.s4.w),
                      Expanded(
                        child: Text(
                          errorText!,
                          style: getRegularStyle(
                            color: ColorManager.error,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
