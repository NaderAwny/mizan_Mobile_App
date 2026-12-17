import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/imported_payments/imported_payments_cubit/imported_payments_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// شرح عربي لصلاحية "الوصول للإشعارات" وحالتها وزر فتح الإعدادات.
/// الشرح الواضح ده شرط أساسي لثقة المستخدم ولسياسة Google Play.
class PaymentCapturePermissionCard extends StatelessWidget {
  final bool listenerEnabled;

  const PaymentCapturePermissionCard({
    super.key,
    required this.listenerEnabled,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: AppMargin.m12.h),
      padding: EdgeInsets.all(AppPadding.p16.r),
      decoration: BoxDecoration(
        color: ColorManager.lightPrimary,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                listenerEnabled
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_off_rounded,
                color: listenerEnabled
                    ? ColorManager.brandGreen
                    : ColorManager.primary,
                size: AppSize.s20.r,
              ),
              SizedBox(width: AppSize.s8.w),
              Expanded(
                child: Text(
                  AppStrings.importedPaymentsPermissionTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s8.h),
          Text(
            AppStrings.importedPaymentsPermissionBody,
            style: getRegularStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s12,
            ),
          ),
          SizedBox(height: AppSize.s12.h),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  listenerEnabled
                      ? AppStrings.importedPaymentsPermissionEnabled
                      : AppStrings.importedPaymentsPermissionDisabled,
                  style: getMediumStyle(
                    color: listenerEnabled
                        ? ColorManager.brandGreen
                        : ColorManager.primary,
                    fontSize: FontSize.s12,
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () =>
                    context.read<ImportedPaymentsCubit>().openListenerSettings(),
                child: Text(AppStrings.importedPaymentsOpenSettings),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
