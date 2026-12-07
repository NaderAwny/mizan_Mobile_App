import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Modal Bottom Sheet for confirming contact deletion (Figma Node #2175:84)
class DeleteContactBottomSheet extends StatelessWidget {
  final String contactName;
  final VoidCallback onConfirmDelete;

  const DeleteContactBottomSheet({
    super.key,
    required this.contactName,
    required this.onConfirmDelete,
  });

  static Future<bool?> show(
    BuildContext context, {
    required String contactName,
    required VoidCallback onConfirmDelete,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorManager.transparent,
      builder: (_) => DeleteContactBottomSheet(
        contactName: contactName,
        onConfirmDelete: onConfirmDelete,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppPadding.p20.w,
        right: AppPadding.p20.w,
        top: AppPadding.p12.h,
        bottom: AppPadding.p24.h + MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.r32.r),
          topRight: Radius.circular(AppRadius.r32.r),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // Top Drag Handle
            Container(
              width: AppSize.s44.w,
              height: AppSize.s4.h,
              decoration: BoxDecoration(
                color: ColorManager.borderDark,
                borderRadius: BorderRadius.circular(AppRadius.r2.r),
              ),
            ),

            SizedBox(height: AppSize.s24.h),

            // Warning Icon Container
            Container(
              width: AppSize.s68.r,
              height: AppSize.s68.r,
              decoration: const BoxDecoration(
                color: ColorManager.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.warning_amber_rounded,
                  color: ColorManager.error,
                  size: AppSize.s34.r,
                ),
              ),
            ),

            SizedBox(height: AppSize.s18.h),

            // Title
            Text(
              AppStrings.deleteContactQuestion,
              textAlign: TextAlign.center,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s18,
              ),
            ),

            SizedBox(height: AppSize.s10.h),

            // Description
            Padding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
              child: Text(
                "سيتم حذف \"$contactName\" وجميع بيانات المعاملات والأقساط الخاصة به نهائياً. لا يمكن التراجع عن هذا الإجراء بعد إتمامه.",
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s13,
                  height: AppSize.s1_6,
                ),
              ),
            ),

            SizedBox(height: AppSize.s28.h),

            // Delete Final Button
            SizedBox(
              width: double.infinity,
              height: AppSize.s80.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.error,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r14.r),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).pop(true);
                  onConfirmDelete();
                },
                child: Text(
                  AppStrings.finalDelete,
                  style: getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s15,
                  ),
                ),
              ),
            ),

            SizedBox(height: AppSize.s10.h),

            // Cancel Button
            SizedBox(
              width: double.infinity,
              height: AppSize.s48.h,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: ColorManager.surfaceVariant,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r14.r),
                  ),
                ),
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(
                  AppStrings.cancel,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
