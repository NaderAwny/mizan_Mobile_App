import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class CustomersEmptySliver extends StatelessWidget {
  final bool isVipMode;

  const CustomersEmptySliver({super.key, required this.isVipMode});

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(AppPadding.p24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: AppSize.s72.r,
                height: AppSize.s72.r,
                decoration: const BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    isVipMode
                        ? Icons.star_border_rounded
                        : Icons.people_outline_rounded,
                    color: ColorManager.textTertiary,
                    size: AppSize.s36.r,
                  ),
                ),
              ),
              SizedBox(height: AppSize.s16.h),
              Text(
                isVipMode
                    ? AppStrings.customersEmptySliverText1
                    : AppStrings.noContactsYet,
                style: getBoldStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
