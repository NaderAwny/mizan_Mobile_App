import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'hint_row.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Validation Hint Card
// ─────────────────────────────────────────────────────────────────────────────
class ValidationHintCard extends StatelessWidget {
  const ValidationHintCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.p14.r),
      decoration: BoxDecoration(
        color: ColorManager.lightSecondary,
        borderRadius: BorderRadius.circular(AppRadius.r12.r),
        border: Border.all(color: ColorManager.secondary.withAlpha(60)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              SvgPicture.asset(
                IconAssets.helpCircle,
                width: AppSize.s16.r,
                height: AppSize.s16.r,
                colorFilter: const ColorFilter.mode(
                  ColorManager.darkSecondary,
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: AppSize.s6.w),
              Text(
                AppStrings.validationHintCardText1,
                style: getSemiBoldStyle(
                  color: ColorManager.darkSecondary,
                  fontSize: FontSize.s13,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s10.h),
          const HintRow(
            icon: IconAssets.checkCircle,
            text: AppStrings.validationHintCardText2,
          ),
          SizedBox(height: AppSize.s6.h),
          const HintRow(
            icon: IconAssets.checkCircle,
            text: AppStrings.validationHintCardText3,
          ),
          SizedBox(height: AppSize.s6.h),
          const HintRow(
            icon: IconAssets.checkCircle,
            text: AppStrings.validationHintCardText4,
          ),
        ],
      ),
    );
  }
}
