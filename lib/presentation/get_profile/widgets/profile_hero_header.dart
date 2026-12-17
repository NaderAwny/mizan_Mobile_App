import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Hero Header — Avatar + Name + Email + Badge
// ─────────────────────────────────────────────────────────────────────────────
class ProfileHeroHeader extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String email;
  final String userType;
  final bool isActive;

  const ProfileHeroHeader({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.userType,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final String initials = _getInitials();
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: ColorManager.primaryGradient,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(AppRadius.r28.r),
          bottomRight: Radius.circular(AppRadius.r28.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppPadding.p16.w,
          AppPadding.p12.h,
          AppPadding.p16.w,
          AppPadding.p28.h,
        ),
        child: Column(
          children: <Widget>[
            // ── AppBar row ──────────────────────────────────────────────────
            Row(
              children: <Widget>[
                GestureDetector(
                  onTap: () => context.popOrGo(Routes.homeRoute),
                  child: Container(
                    width: AppSize.s36.r,
                    height: AppSize.s36.r,
                    decoration: BoxDecoration(
                      color: ColorManager.white.withAlpha(30),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: ColorManager.white,
                      size: AppSize.s16.r,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  AppStrings.profile,
                  style: getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s17,
                  ),
                ),
                const Spacer(),
                SizedBox(width: AppSize.s36.r),
              ],
            ),

            SizedBox(height: AppSize.s20.h),

            // ── Avatar circle ──────────────────────────────────────────────
            Container(
              width: AppSize.s84.r,
              height: AppSize.s84.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: ColorManager.white.withAlpha(25),
                border: Border.all(
                  color: ColorManager.white.withAlpha(80),
                  width: AppSize.s3,
                ),
              ),
              child: Center(
                child: Text(
                  initials,
                  style: getExtraBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s28,
                  ),
                ),
              ),
            ),

            SizedBox(height: AppSize.s12.h),

            // ── Name ────────────────────────────────────────────────────────
            Text(
              '$firstName $lastName'.trim().isEmpty
                  ? AppStrings.profileNoName
                  : '$firstName $lastName'.trim(),
              style: getBoldStyle(
                color: ColorManager.white,
                fontSize: FontSize.s20,
              ),
            ),

            SizedBox(height: AppSize.s4.h),

            // ── Email ────────────────────────────────────────────────────────
            if (email.isNotEmpty)
              Text(
                email,
                style: getRegularStyle(
                  color: ColorManager.white.withAlpha(200),
                  fontSize: FontSize.s13,
                ),
              ),

            SizedBox(height: AppSize.s10.h),

            // ── Active badge ─────────────────────────────────────────────────
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.p12.w,
                vertical: AppPadding.p4.h,
              ),
              decoration: BoxDecoration(
                color: isActive
                    ? ColorManager.white.withAlpha(30)
                    : ColorManager.error.withAlpha(60),
                borderRadius: BorderRadius.circular(AppRadius.r100.r),
                border: Border.all(
                  color: ColorManager.white.withAlpha(60),
                  width: AppSize.s1,
                ),
              ),
              child: Text(
                isActive
                    ? AppStrings.profileActive
                    : AppStrings.profileInactive,
                style: getMediumStyle(
                  color: ColorManager.white,
                  fontSize: FontSize.s12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getInitials() {
    final String f = firstName.isNotEmpty ? firstName[0].toUpperCase() : '';
    final String l = lastName.isNotEmpty ? lastName[0].toUpperCase() : '';
    return '$f$l'.isEmpty ? '?' : '$f$l';
  }
}
