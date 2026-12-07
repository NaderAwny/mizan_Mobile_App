import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class DragHandle extends StatelessWidget {
  const DragHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: EdgeInsets.only(top: AppMargin.m12.h, bottom: AppMargin.m16.h),
        width: AppSize.s44.w,
        height: AppSize.s4.h,
        decoration: BoxDecoration(
          color: ColorManager.border,
          borderRadius: BorderRadius.circular(AppRadius.r999.r),
        ),
      ),
    );
  }
}
