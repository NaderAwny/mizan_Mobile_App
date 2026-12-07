import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class RecentTransactionsEmptyState extends StatelessWidget {
  const RecentTransactionsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        children: <Widget>[
          SvgPicture.asset(
            ImageAssets.illustrationEmpty,
            width: 70.r,
            height: 70.r,
          ),
          SizedBox(height: 12.h),
          Text(
            AppStrings.noTransactionsTitle,
            textAlign: TextAlign.center,
            style: getBoldStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s13,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            AppStrings.noTransactionsSubtitle,
            textAlign: TextAlign.center,
            style: getMediumStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s11,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
