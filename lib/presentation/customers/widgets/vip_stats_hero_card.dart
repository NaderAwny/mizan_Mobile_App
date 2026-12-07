import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Hero Stats Banner for VIP Clients List (Figma Node #2025:647)
class VipStatsHeroCard extends StatelessWidget {
  final int totalVipCount;
  final int totalPages;

  const VipStatsHeroCard({
    super.key,
    required this.totalVipCount,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p18.w,
        vertical: AppPadding.p16.h,
      ),
      margin: EdgeInsets.only(bottom: AppMargin.m16.h),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: <Color>[ColorManager.cFFBA704F, ColorManager.cFFD6A75D],
        ),
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.c28C57B57,
            offset: Offset(0, 6),
            blurRadius: AppSize.s16,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Top Row: Title & Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              // Badge: كبار العملاء
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p10.w,
                  vertical: AppPadding.p4.h,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.white.withAlpha(50),
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                  border: Border.all(
                    color: ColorManager.white.withAlpha(40),
                    width: AppSize.s1,
                  ),
                ),
                child: Text(
                  AppStrings.vipTopClients,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s12,
                  ),
                ),
              ),

              // Title: إحصائيات عملاء VIP
              Flexible(
                child: Text(
                  AppStrings.vipStatsTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s15,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),

          SizedBox(height: AppSize.s18.h),

          // Bottom Stats Row: 2 Balanced Expanded Columns
          Row(
            children: <Widget>[
              // Right Column (in RTL): Total Pages
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "$totalPages ${AppStrings.pages}",
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s20,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: AppSize.s3.h),
                    Text(
                      AppStrings.totalPagesTitle,
                      style: getMediumStyle(
                        color: ColorManager.cFF4A3E36,
                        fontSize: FontSize.s11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),

              SizedBox(width: AppSize.s12.w),

              // Left Column (in RTL): VIP Clients Count
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Text(
                      "$totalVipCount ${AppStrings.client}",
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s20,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: AppSize.s3.h),
                    Text(
                      AppStrings.totalVipClients,
                      style: getMediumStyle(
                        color: ColorManager.cFF4A3E36,
                        fontSize: FontSize.s11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
