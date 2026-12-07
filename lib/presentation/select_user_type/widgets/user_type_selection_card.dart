import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// User Type Selection Card Widget
// Matches Figma: Node #2025:34 & Node #2025:42
// ─────────────────────────────────────────────────────────────────────────────
class UserTypeSelectionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String icon;
  final bool isSelected;
  final VoidCallback onTap;

  const UserTypeSelectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppDuration.d200,
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(
          color: isSelected ? ColorManager.primary : ColorManager.border,
          width: isSelected ? 2.0 : 1.0,
        ),
        boxShadow: isSelected
            ? <BoxShadow>[
                BoxShadow(
                  color: ColorManager.primary.withAlpha(25),
                  blurRadius: AppSize.s14,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          child: Padding(
            padding: EdgeInsets.all(AppPadding.p16.r),
            child: Row(
              children: <Widget>[
                // Radio Indicator (Figma Node #2025:35 & #2025:43)
                AnimatedContainer(
                  duration: AppDuration.d200,
                  width: AppSize.s22.r,
                  height: AppSize.s22.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorManager.surface,
                    border: Border.all(
                      color: isSelected
                          ? ColorManager.primary
                          : ColorManager.border,
                      width: AppSize.s2,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: AppSize.s12.r,
                            height: AppSize.s12.r,
                            decoration: const BoxDecoration(
                              color: ColorManager.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                      : null,
                ),

                SizedBox(width: AppSize.s16.w),

                // Text Content: Title & Subtitle (Figma Node #2025:37)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      SizedBox(height: AppSize.s2.h),
                      Text(
                        subtitle,
                        style: getMediumStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                          height: AppSize.s1_35,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(width: AppSize.s12.w),

                // Icon Background Container (Figma Node #2025:40 & #2025:47)
                AnimatedContainer(
                  duration: AppDuration.d200,
                  width: AppSize.s44.r,
                  height: AppSize.s44.r,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.lightSecondary
                        : ColorManager.background,
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      icon,
                      width: AppSize.s22.r,
                      height: AppSize.s22.r,
                      colorFilter: ColorFilter.mode(
                        isSelected
                            ? ColorManager.primary
                            : ColorManager.textSecondary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
