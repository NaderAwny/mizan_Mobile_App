import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class HeaderIconButton extends StatelessWidget {
  final String? icon;
  final IconData? iconData;
  final int badgeCount;
  final VoidCallback onTap;

  const HeaderIconButton({
    super.key,
    this.icon,
    this.iconData,
    this.badgeCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorManager.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.r12.r),
        child: Container(
          width: AppSize.s42.r,
          height: AppSize.s42.r,
          decoration: BoxDecoration(
            color: ColorManager.surface,
            borderRadius: BorderRadius.circular(AppRadius.r12.r),
            border: Border.all(color: ColorManager.border, width: AppSize.s1),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: ColorManager.black.withAlpha(8),
                blurRadius: AppSize.s8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: <Widget>[
              if (icon != null)
                SvgPicture.asset(
                  icon!,
                  width: AppSize.s20.r,
                  height: AppSize.s20.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.textPrimary,
                    BlendMode.srcIn,
                  ),
                )
              else if (iconData != null)
                Icon(
                  iconData,
                  size: AppSize.s22.r,
                  color: ColorManager.textPrimary,
                ),
              if (badgeCount > 0)
                Positioned(
                  top: AppSize.s2.r,
                  right: AppSize.s2.r,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: badgeCount > AppPadding.p9
                          ? AppPadding.p4.w
                          : AppPadding.p1.w,
                      vertical: AppPadding.p1.h,
                    ),
                    constraints: BoxConstraints(
                      minWidth: AppSize.s16.r,
                      minHeight: AppSize.s16.r,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.cFFE41E3F, // Red badge (Facebook red)
                      borderRadius: BorderRadius.circular(AppRadius.r9.r),
                      border: Border.all(
                        color: ColorManager.surface,
                        width: AppSize.s1_5.r,
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: ColorManager.cFFE41E3F.withValues(alpha: 0.45),
                          blurRadius: AppSize.s4.r,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        badgeCount > 99 ? '99+' : '$badgeCount',
                        style: TextStyle(
                          color: ColorManager.white,
                          fontSize: badgeCount > 99
                              ? FontSize.s8.sp
                              : FontSize.s9_5.sp,
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
