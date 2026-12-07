import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class SummaryMetricTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String amountText;

  const SummaryMetricTile({
    super.key,
    required this.icon,
    required this.label,
    required this.amountText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: AppSize.s30.w,
          height: AppSize.s30.w,
          decoration: BoxDecoration(
            color: ColorManager.white.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(AppRadius.r8.r),
          ),
          child: Icon(icon, color: ColorManager.white, size: FontSize.s16.sp),
        ),
        SizedBox(width: AppSize.s8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getRegularStyle(
                  fontSize: FontSize.s11,
                  color: ColorManager.white.withValues(alpha: 0.85),
                ),
              ),
              SizedBox(height: AppSize.s2.h),
              Text(
                amountText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getBoldStyle(
                  fontSize: FontSize.s13,
                  color: ColorManager.white,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
