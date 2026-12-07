import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class QuickCollectView extends StatelessWidget {
  const QuickCollectView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBar(
        backgroundColor: ColorManager.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_forward_ios_rounded,
            color: ColorManager.textPrimary,
            size: AppSize.s18.r,
          ),
          onPressed: () => context.popOrGo(Routes.homeRoute),
        ),
        title: Text(
          AppStrings.quickCollectViewText1,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s16,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(AppPadding.p20.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Container(
                width: AppSize.s88.r,
                height: AppSize.s88.r,
                decoration: BoxDecoration(
                  color: ColorManager.successContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ColorManager.success.withAlpha(60),
                    width: AppSize.s1_5,
                  ),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    IconAssets.arrowDownLeft,
                    width: AppSize.s40.r,
                    height: AppSize.s40.r,
                    colorFilter: const ColorFilter.mode(
                      ColorManager.success,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
              SizedBox(height: AppSize.s24.h),
              Text(
                AppStrings.quickCollect,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s20,
                ),
              ),
              SizedBox(height: AppSize.s10.h),
              Text(
                AppStrings.quickCollectViewText2,
                textAlign: TextAlign.center,
                style: getMediumStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s14,
                  height: AppSize.s1_5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
