import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class NoEmailNoteBanner extends StatelessWidget {
  const NoEmailNoteBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p12.w,
        vertical: AppPadding.p10.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.lightSecondary.withAlpha(80),
        borderRadius: BorderRadius.circular(AppRadius.r12.r),
        border: Border.all(
          color: ColorManager.secondary.withAlpha(60),
          width: AppSize.s1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(
            Icons.info_outline_rounded,
            size: AppSize.s18.r,
            color: ColorManager.secondary,
          ),
          SizedBox(width: AppSize.s8.w),
          Expanded(
            child: Text(
              AppStrings.runRemindersNoEmailNote,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s11,
                height: AppSize.s1_35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
