import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Step Indicator
// ─────────────────────────────────────────────────────────────────────────────
class StepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  const StepIndicator({
    super.key,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List<Widget>.generate(totalSteps, (int index) {
        final bool isActive = index < currentStep;
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(left: index > 0 ? AppMargin.m6.w : 0),
            height: AppSize.s4.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.r2.r),
              gradient: isActive ? ColorManager.primaryGradient : null,
              color: isActive ? null : ColorManager.border,
            ),
          ),
        );
      }),
    );
  }
}
