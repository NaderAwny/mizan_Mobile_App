import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/widgets/statistics_sections.dart';

class KpiCard extends StatelessWidget {
  const KpiCard({
    super.key,
    required this.label,
    required this.amount,
    required this.badgeLabel,
    required this.isPositive,
  });

  final String label;
  final double amount;
  final String badgeLabel;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final Color valueColor = isPositive
        ? ColorManager.success
        : ColorManager.error;
    final Color bgColor = isPositive
        ? ColorManager.successContainer
        : ColorManager.errorContainer;
    final IconData arrowIcon = isPositive
        ? Icons.north_east_rounded
        : Icons.south_west_rounded;
    final String formatted = StatisticsFormatters.amountFormat.format(amount);

    return Container(
      padding: EdgeInsets.all(AppPadding.p14.r),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: AppBorderRadius.r20,
        boxShadow: const <BoxShadow>[AppShadows.cardShadow],
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                width: AppSize.s32.r,
                height: AppSize.s32.r,
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(arrowIcon, size: AppSize.s16.r, color: valueColor),
              ),
              Expanded(
                child: Text(
                  label,
                  textAlign: TextAlign.end,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s10.h),
          Text(
            '$formatted EGP',
            style: getBoldStyle(color: valueColor, fontSize: FontSize.s16),
            textAlign: TextAlign.end,
            textDirection: TextDirection.ltr,
          ),
          SizedBox(height: AppSize.s6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p6.w,
                  vertical: AppPadding.p2.h,
                ),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      isPositive
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      size: AppSize.s9.r,
                      color: valueColor,
                    ),
                    SizedBox(width: AppSize.s3.w),
                    Text(
                      badgeLabel,
                      style: getSemiBoldStyle(
                        color: valueColor,
                        fontSize: FontSize.s9,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
