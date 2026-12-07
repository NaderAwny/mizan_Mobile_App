import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class SummaryCard extends StatelessWidget {
  final String title;
  final num amount;
  final String subtitle;
  final String iconPath;
  final Color accentColor;
  final Color containerColor;

  const SummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.iconPath,
    required this.accentColor,
    required this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppPadding.p14.r),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.c081C1816,
            blurRadius: AppSize.s8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Header: Icon badge & Title
          Row(
            children: <Widget>[
              Container(
                width: AppSize.s32.r,
                height: AppSize.s32.r,
                decoration: BoxDecoration(
                  color: containerColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    iconPath,
                    width: AppSize.s16.r,
                    height: AppSize.s16.r,
                    colorFilter: ColorFilter.mode(accentColor, BlendMode.srcIn),
                  ),
                ),
              ),
              SizedBox(width: AppSize.s8.w),
              Expanded(
                child: Text(
                  title,
                  style: getBoldStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s10.h),
          // Amount
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: <Widget>[
              Flexible(
                child: Text(
                  InstallmentFormatters.formatAmount(amount),
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s18,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSize.s4.w),
              Text(
                AppStrings.egp,
                style: getRegularStyle(
                  color: ColorManager.textTertiary,
                  fontSize: FontSize.s10,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s4.h),
          // Subtitle / context info
          Text(
            subtitle,
            style: getRegularStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s10,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
