import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class NotificationsFilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NotificationsFilterPill({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorManager.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.r999.r),
        child: AnimatedContainer(
          duration: AppDuration.d200,
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p20.w,
            vertical: AppPadding.p8.h,
          ),
          decoration: BoxDecoration(
            color: isSelected ? ColorManager.primary : ColorManager.surface,
            borderRadius: BorderRadius.circular(AppRadius.r999.r),
            border: Border.all(
              color: isSelected ? ColorManager.primary : ColorManager.border,
              width: AppSize.s1,
            ),
            boxShadow: isSelected
                ? const <BoxShadow>[
                    BoxShadow(
                      color: ColorManager.c2AC57B57,
                      blurRadius: AppSize.s8,
                      offset: Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            style: isSelected
                ? getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s13,
                    height: AppSize.s1_2,
                  )
                : getMediumStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s13,
                    height: AppSize.s1_2,
                  ),
          ),
        ),
      ),
    );
  }
}
