import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// نقطة دخول Inbox "عمليات وصلت" من الهوم.
class ImportedPaymentsEntryCard extends StatelessWidget {
  const ImportedPaymentsEntryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push(Routes.importedPaymentsRoute),
      borderRadius: BorderRadius.circular(AppRadius.r16.r),
      child: Container(
        padding: EdgeInsets.all(AppPadding.p16.r),
        decoration: BoxDecoration(
          color: ColorManager.surface,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          border: Border.all(color: ColorManager.border, width: AppSize.s1),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              Icons.account_balance_wallet_rounded,
              color: ColorManager.brandGreen,
              size: AppSize.s24.r,
            ),
            SizedBox(width: AppSize.s12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    AppStrings.importedPaymentsEntryTitle,
                    style: getBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                  SizedBox(height: AppSize.s2.h),
                  Text(
                    AppStrings.importedPaymentsEntrySubtitle,
                    style: getRegularStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s11,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_back_ios_rounded,
              color: ColorManager.textSecondary,
              size: AppSize.s16.r,
            ),
          ],
        ),
      ),
    );
  }
}
