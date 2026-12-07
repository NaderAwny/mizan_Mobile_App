import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class EmptyStatisticsTransactions extends StatelessWidget {
  const EmptyStatisticsTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppPadding.p28.h,
        horizontal: AppPadding.p16.w,
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: AppSize.s48.r,
            height: AppSize.s48.r,
            decoration: const BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.receipt_long_outlined,
              size: AppSize.s24.r,
              color: ColorManager.textTertiary,
            ),
          ),
          SizedBox(height: AppSize.s10.h),
          Text(
            AppStrings.emptyStatisticsTransactionsText1,
            style: getMediumStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s13,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: AppSize.s4.h),
          Text(
            AppStrings.emptyStatisticsTransactionsText2,
            style: getRegularStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
