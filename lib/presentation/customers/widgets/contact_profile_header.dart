import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Top profile header banner for Contact Details (Figma Node #3:1234)
class ContactProfileHeader extends StatelessWidget {
  final ContactProfile profile;

  const ContactProfileHeader({super.key, required this.profile});

  String _getInitialLetter(String name) {
    final String trimmed = name.trim();
    if (trimmed.isEmpty) return AppStrings.contactCardText1;
    return trimmed.substring(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        left: AppPadding.p20.w,
        right: AppPadding.p20.w,
        top: AppPadding.p20.h,
        bottom: AppPadding.p30.h,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: <Color>[
            ColorManager.darkPrimary,
            ColorManager.secondary,
            ColorManager.primary,
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(AppRadius.r32.r),
          bottomRight: Radius.circular(AppRadius.r32.r),
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.c28A8623B,
            offset: Offset(0, 8),
            blurRadius: AppSize.s18,
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          // Circular White Avatar Container
          Container(
            width: AppSize.s80.r,
            height: AppSize.s80.r,
            decoration: const BoxDecoration(
              color: ColorManager.white,
              shape: BoxShape.circle,
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: ColorManager.c18000000,
                  offset: Offset(0, 4),
                  blurRadius: AppSize.s12,
                ),
              ],
            ),
            child: Center(
              child: Text(
                _getInitialLetter(profile.contactName),
                style: getBoldStyle(
                  color: ColorManager.darkPrimary,
                  fontSize: FontSize.s32,
                ),
              ),
            ),
          ),

          SizedBox(height: AppSize.s16.h),

          // Name and VIP Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (profile.isVip) ...<Widget>[
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p10.w,
                    vertical: AppPadding.p3.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.white.withAlpha(220),
                    borderRadius: BorderRadius.circular(AppRadius.r8.r),
                  ),
                  child: Text(
                    AppStrings.vipClientBadge,
                    style: getBoldStyle(
                      color: ColorManager.darkSecondary,
                      fontSize: FontSize.s11,
                    ),
                  ),
                ),
                SizedBox(width: AppSize.s8.w),
              ],
              Flexible(
                child: Text(
                  profile.contactName,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s20,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSize.s10.h),

          // Phone Row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                profile.phoneNumber,
                textDirection: TextDirection.ltr,
                style: getMediumStyle(
                  color: ColorManager.white.withAlpha(240),
                  fontSize: FontSize.s13,
                ),
              ),
              SizedBox(width: AppSize.s6.w),
              Icon(
                Icons.phone_outlined,
                color: ColorManager.white.withAlpha(240),
                size: AppSize.s16.r,
              ),
            ],
          ),

          if (profile.contactEmail.isNotEmpty) ...<Widget>[
            SizedBox(height: AppSize.s6.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  profile.contactEmail,
                  style: getRegularStyle(
                    color: ColorManager.white.withAlpha(220),
                    fontSize: FontSize.s12,
                  ),
                ),
                SizedBox(width: AppSize.s6.w),
                Icon(
                  Icons.mail_outline_rounded,
                  color: ColorManager.white.withAlpha(220),
                  size: AppSize.s15.r,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
