import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Important Notice Card — Figma Node #2131:101
// ─────────────────────────────────────────────────────────────────────────────
class SendOtpImportantNoticeCard extends StatelessWidget {
  const SendOtpImportantNoticeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.p16.r),
      decoration: BoxDecoration(
        color: ColorManager.warningBg,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(
          color: ColorManager.warningBorder,
          width: AppSize.s1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                AppStrings.importantNoticeCardText1,
                style: getExtraBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s14,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s8.h),
          Text(
            AppStrings.sendOtpImportantNoticeCardText1,
            style: getMediumStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s12_5.sp,
              height: AppSize.s1_6,
            ),
          ),
        ],
      ),
    );
  }
}
