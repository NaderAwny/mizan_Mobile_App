import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Header Section
// ─────────────────────────────────────────────────────────────────────────────
class RegisterHeaderSection extends StatelessWidget {
  const RegisterHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        // Back button
        // GestureDetector(
        //   onTap: () => Navigator.of(context).pop(),
        //   child: Container(
        //     width: 40.r,
        //     height: 40.r,
        //     decoration: BoxDecoration(
        //       color: ColorManager.surface,
        //       borderRadius: BorderRadius.circular(AppRadius.r12.r),
        //       border: Border.all(color: ColorManager.border),
        //     ),
        //     child: Center(
        //       child: SvgPicture.asset(
        //         IconAssets.arrowLeft,
        //         width: 20.r,
        //         height: 20.r,
        //         colorFilter: const ColorFilter.mode(
        //           ColorManager.textPrimary,
        //           BlendMode.srcIn,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
        const Spacer(),
        // Logo
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerEnd,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // 1. حاوية لوجو ميزان (Logo Box Icon)
              Image.asset(
                ImageAssets.logoBoxFigmaPng,
                width: AppSize.s80.w,
                height: AppSize.s75.w,
                fit: BoxFit.contain,
              ),
              SizedBox(width: AppSize.s1.w),
              // 2. كلمة ميزان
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
