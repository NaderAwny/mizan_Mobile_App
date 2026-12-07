import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Filter tabs capsule bar for Contacts / VIP list (Figma Node #2025:647)
class VipFilterTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const VipFilterTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: AppMargin.m10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: List<Widget>.generate(tabs.length, (int index) {
          final bool isSelected = selectedIndex == index;
          return Padding(
            padding: EdgeInsets.only(left: AppPadding.p8.w),
            child: Material(
              color: ColorManager.transparent,
              child: InkWell(
                onTap: () => onTabSelected(index),
                borderRadius: BorderRadius.circular(AppRadius.r20.r),
                child: AnimatedContainer(
                  duration: AppDuration.d200,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p18.w,
                    vertical: AppPadding.p8.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.primary
                        : ColorManager.surface,
                    borderRadius: BorderRadius.circular(AppRadius.r20.r),
                    border: Border.all(
                      color: isSelected
                          ? ColorManager.primary
                          : ColorManager.border,
                      width: AppSize.s1_2,
                    ),
                    boxShadow: isSelected
                        ? <BoxShadow>[
                            BoxShadow(
                              color: ColorManager.primary.withAlpha(40),
                              offset: const Offset(0, 3),
                              blurRadius: AppSize.s6,
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    tabs[index],
                    style: getMediumStyle(
                      color: isSelected
                          ? ColorManager.white
                          : ColorManager.textSecondary,
                      fontSize: FontSize.s13,
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
