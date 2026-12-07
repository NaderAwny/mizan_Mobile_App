import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class BulletRow extends StatelessWidget {
  final String icon;
  final String text;

  const BulletRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: AppSize.s28.r,
          height: AppSize.s28.r,
          decoration: const BoxDecoration(
            color: ColorManager.lightPrimary,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: SvgPicture.asset(
              icon,
              width: AppSize.s14.r,
              height: AppSize.s14.r,
              colorFilter: const ColorFilter.mode(
                ColorManager.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        SizedBox(width: AppSize.s10.w),
        Expanded(
          child: Text(
            text,
            style: getMediumStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s13,
            ),
          ),
        ),
      ],
    );
  }
}
