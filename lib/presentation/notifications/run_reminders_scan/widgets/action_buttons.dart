import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/notifications/run_reminders_scan/run_reminders_scan_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          width: double.infinity,
          height: AppSize.s48.h,
          child: ElevatedButton(
            onPressed: () => context.read<RunRemindersScanCubit>().run(),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              foregroundColor: ColorManager.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r12.r),
              ),
              elevation: 0,
            ),
            child: Text(
              AppStrings.runRemindersConfirm,
              style: getBoldStyle(
                color: ColorManager.white,
                fontSize: FontSize.s14,
              ),
            ),
          ),
        ),
        SizedBox(height: AppSize.s8.h),
        SizedBox(
          width: double.infinity,
          height: AppSize.s40.h,
          child: TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              AppStrings.cancel,
              style: getMediumStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s13,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
