import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Status Chip
// ─────────────────────────────────────────────────────────────────────────────
class StatusChip extends StatelessWidget {
  final bool isActive;
  const StatusChip({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p10.w,
        vertical: AppPadding.p4.h,
      ),
      decoration: BoxDecoration(
        color: isActive
            ? ColorManager.successContainer
            : ColorManager.errorContainer,
        borderRadius: BorderRadius.circular(AppRadius.r100.r),
      ),
      child: Text(
        isActive ? AppStrings.profileActive : AppStrings.profileInactive,
        style: getMediumStyle(
          color: isActive ? ColorManager.success : ColorManager.error,
          fontSize: FontSize.s12,
        ),
      ),
    );
  }
}
