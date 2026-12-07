import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Header
// ─────────────────────────────────────────────────────────────────────────────
class DrawerHeader extends StatelessWidget {
  const DrawerHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p20.w,
        vertical: AppPadding.p20.h,
      ),
      decoration: const BoxDecoration(gradient: ColorManager.primaryGradient),
      child: Row(
        children: <Widget>[
          // Logo
          Image.asset(
            ImageAssets.logoBoxFigmaPng,
            width: AppSize.s48.r,
            height: AppSize.s48.r,
            fit: BoxFit.contain,
          ),
          SizedBox(width: AppSize.s12.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                AppStrings.appName,
                style: getExtraBoldStyle(
                  color: ColorManager.white,
                  fontSize: FontSize.s22,
                ),
              ),
              Text(
                AppStrings.appTagline,
                style: getRegularStyle(
                  color: ColorManager.white.withAlpha(200),
                  fontSize: FontSize.s12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
