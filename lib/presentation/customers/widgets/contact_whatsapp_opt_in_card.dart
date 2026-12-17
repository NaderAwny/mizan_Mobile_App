import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// موافقة العميل على تذكيرات واتساب — بتتظبط من صفحة العميل
class ContactWhatsAppOptInCard extends StatelessWidget {
  final bool whatsAppOptIn;
  final bool isUpdating;
  final ValueChanged<bool> onChanged;

  const ContactWhatsAppOptInCard({
    super.key,
    required this.whatsAppOptIn,
    required this.isUpdating,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p14.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1_2),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.shadowWarm,
            offset: Offset(0, 2),
            blurRadius: AppSize.s8,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: EdgeInsets.all(AppPadding.p6.r),
            decoration: BoxDecoration(
              color: ColorManager.successContainer,
              borderRadius: BorderRadius.circular(AppRadius.r8.r),
            ),
            child: Icon(
              Icons.chat_outlined,
              color: ColorManager.success,
              size: AppSize.s16.r,
            ),
          ),
          SizedBox(width: AppSize.s8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppStrings.whatsAppOptInTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s13,
                  ),
                ),
                SizedBox(height: AppSize.s4.h),
                Text(
                  whatsAppOptIn
                      ? AppStrings.whatsAppOptInOn
                      : AppStrings.whatsAppOptInOff,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12,
                    height: AppSize.s1_4,
                  ),
                ),
              ],
            ),
          ),
          if (isUpdating)
            SizedBox(
              width: AppSize.s20.r,
              height: AppSize.s20.r,
              child: const CircularProgressIndicator(strokeWidth: 2),
            )
          else
            Switch.adaptive(
              value: whatsAppOptIn,
              activeThumbColor: ColorManager.success,
              onChanged: onChanged,
            ),
        ],
      ),
    );
  }
}
