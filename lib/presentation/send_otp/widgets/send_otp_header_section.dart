import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Header Section — matches Figma & Register screen
// ─────────────────────────────────────────────────────────────────────────────
class SendOtpHeaderSection extends StatelessWidget {
  const SendOtpHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        // Back button (36x36 / 40x40 rounded) — shown only when there is a route to pop
        if (context.canPop())
          GestureDetector(
            onTap: () => context.pop(),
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
          )
        else
          SizedBox(width: AppSize.s36.r, height: AppSize.s36.r),
        const Spacer(),
        // Mizan Logo (Box icon + app name)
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
