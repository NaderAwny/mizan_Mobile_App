import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class HintRow extends StatelessWidget {
  final String icon;
  final String text;
  const HintRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(top: AppPadding.p1.h),
          child: SvgPicture.asset(
            icon,
            width: AppSize.s13.r,
            height: AppSize.s13.r,
            colorFilter: const ColorFilter.mode(
              ColorManager.success,
              BlendMode.srcIn,
            ),
          ),
        ),
        SizedBox(width: AppSize.s8.w),
        Expanded(
          child: Text(
            text,
            style: getRegularStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s12,
              height: AppSize.s1_5,
            ),
          ),
        ),
      ],
    );
  }
}
