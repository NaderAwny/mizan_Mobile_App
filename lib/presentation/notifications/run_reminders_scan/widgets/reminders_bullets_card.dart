import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'bullet_row.dart';

class RemindersBulletsCard extends StatelessWidget {
  const RemindersBulletsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.p14.r),
      decoration: BoxDecoration(
        color: ColorManager.surfaceVariant,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
      ),
      child: Column(
        children: <Widget>[
          const BulletRow(
            icon: IconAssets.bell,
            text: AppStrings.runRemindersInApp,
          ),
          SizedBox(height: AppSize.s10.h),
          Divider(color: ColorManager.border, height: AppSize.s1.h),
          SizedBox(height: AppSize.s10.h),
          const BulletRow(
            icon: IconAssets.mailPlus,
            text: AppStrings.runRemindersEmail,
          ),
        ],
      ),
    );
  }
}
