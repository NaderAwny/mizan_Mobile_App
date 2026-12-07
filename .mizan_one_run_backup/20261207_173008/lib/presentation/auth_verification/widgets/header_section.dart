import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Header Section — matches Figma & Register/SendOtp screens
// ─────────────────────────────────────────────────────────────────────────────
class HeaderSection extends StatelessWidget {
  final VoidCallback? onBack;

  const HeaderSection({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        // Back button (36x36 rounded)
        GestureDetector(
          onTap: () {
            if (onBack != null) {
              onBack!();
            } else if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              Navigator.of(context).pushReplacementNamed(Routes.registerRoute);
            }
          },
          child: Container(
            width: AppSize.s36.r,
            height: AppSize.s36.r,
            decoration: BoxDecoration(
              color: ColorManager.surface,
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              border: Border.all(color: ColorManager.border),
            ),
            child: Center(
              child: SvgPicture.asset(
                IconAssets.arrowLeft,
                width: AppSize.s18.r,
                height: AppSize.s18.r,
                colorFilter: const ColorFilter.mode(
                  ColorManager.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
        const Spacer(),
        // Mizan Logo Box + App Name
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerEnd,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                ImageAssets.logoBoxFigmaPng,
                width: AppSize.s76.w,
                height: AppSize.s70.w,
                fit: BoxFit.contain,
              ),
              SizedBox(width: AppSize.s2.w),
              Text(
                AppStrings.appName,
                maxLines: 1,
                softWrap: false,
                style: getBlackStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s17,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
