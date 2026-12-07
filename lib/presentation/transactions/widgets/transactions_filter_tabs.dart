import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────
// Horizontal Filter Pills Bar (Figma Node #3:116)
// ─────────────────────────────────────────────────────────────
class TransactionsFilterTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const TransactionsFilterTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.s60.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: tabs.length,
        separatorBuilder: (_, _) => SizedBox(width: AppSize.s8.w),
        itemBuilder: (BuildContext context, int index) {
          final bool isSelected = selectedIndex == index;
          return Material(
            color: ColorManager.transparent,
            child: InkWell(
              onTap: () => onTabSelected(index),
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
              child: AnimatedContainer(
                duration: AppDuration.d200,
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p16.w,
                  vertical: AppPadding.p7.h,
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
                    width: AppSize.s1,
                  ),
                  boxShadow: isSelected
                      ? <BoxShadow>[
                          BoxShadow(
                            color: ColorManager.primary.withAlpha(40),
                            offset: const Offset(0, 2),
                            blurRadius: AppSize.s5,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: getMediumStyle(
                      color: isSelected
                          ? ColorManager.white
                          : ColorManager.textSecondary,
                      fontSize: FontSize.s12,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
