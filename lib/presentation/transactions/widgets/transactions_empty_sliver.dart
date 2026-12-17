import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class TransactionsEmptySliver extends StatelessWidget {
  final bool hasSearchQuery;
  final VoidCallback onAddTransaction;

  const TransactionsEmptySliver({
    super.key,
    required this.hasSearchQuery,
    required this.onAddTransaction,
  });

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
                width: AppSize.s76.r,
                height: AppSize.s76.r,
                decoration: const BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    ImageAssets.illustrationEmpty,
                    width: AppSize.s44.r,
                    height: AppSize.s44.r,
                  ),
                ),
              ),
              SizedBox(height: AppSize.s18.h),
              Text(
                hasSearchQuery
                    ? AppStrings.transactionsEmptySliverText1
                    : AppStrings.noTransactionsTitle,
                textAlign: TextAlign.center,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s15,
                ),
              ),
              SizedBox(height: AppSize.s6.h),
              Text(
                hasSearchQuery
                    ? AppStrings.transactionsEmptySliverText2
                    : AppStrings.noTransactionsSubtitle,
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s12,
                  height: AppSize.s1_4,
                ),
              ),
              if (!hasSearchQuery) ...<Widget>[
                SizedBox(height: AppSize.s24.h),
                ElevatedButton.icon(
                  onPressed: onAddTransaction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.p20.w,
                      vertical: AppPadding.p10.h,
                    ),
                  ),
                  icon: Icon(
                    Icons.add_rounded,
                    color: ColorManager.white,
                    size: AppSize.s18.r,
                  ),
                  label: Text(
                    AppStrings.recordFirstTransaction,
                    style: getBoldStyle(
                      color: ColorManager.white,
                      fontSize: FontSize.s13,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
