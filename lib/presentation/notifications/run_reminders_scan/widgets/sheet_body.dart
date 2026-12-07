import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'action_buttons.dart';
import 'drag_handle.dart';
import 'header_icon.dart';
import 'no_email_note_banner.dart';
import 'reminders_bullets_card.dart';

class SheetBody extends StatelessWidget {
  const SheetBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const DragHandle(),
        const HeaderIcon(),
        SizedBox(height: AppSize.s12.h),
        Text(
          AppStrings.runRemindersTitle,
          textAlign: TextAlign.center,
          style: getExtraBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s18,
          ),
        ),
        SizedBox(height: AppSize.s8.h),
        Text(
          AppStrings.runRemindersDescription,
          textAlign: TextAlign.center,
          style: getRegularStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s13,
            height: AppSize.s1_4,
          ),
        ),
        SizedBox(height: AppSize.s16.h),
        const RemindersBulletsCard(),
        SizedBox(height: AppSize.s12.h),
        const NoEmailNoteBanner(),
        SizedBox(height: AppSize.s20.h),
        const ActionButtons(),
      ],
    );
  }
}
