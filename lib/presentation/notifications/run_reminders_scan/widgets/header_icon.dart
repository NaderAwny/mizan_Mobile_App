import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class HeaderIcon extends StatelessWidget {
  const HeaderIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: AppSize.s60.r,
        height: AppSize.s60.r,
        decoration: BoxDecoration(
          color: ColorManager.lightPrimary,
          shape: BoxShape.circle,
          border: Border.all(
            color: ColorManager.primary.withAlpha(45),
            width: AppSize.s1_5,
          ),
        ),
        child: Center(
          child: SvgPicture.asset(
            IconAssets.mailPlus,
            width: AppSize.s28.r,
            height: AppSize.s28.r,
            colorFilter: const ColorFilter.mode(
              ColorManager.primary,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
    );
  }
}
