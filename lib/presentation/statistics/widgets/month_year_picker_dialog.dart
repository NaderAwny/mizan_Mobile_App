import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

// ─── Month & Year Picker Dialog (Without Days) ───────────────
class MonthYearPickerDialog extends StatelessWidget {
  final int initialYear;
  final int initialMonth;

  const MonthYearPickerDialog({
    super.key,
    required this.initialYear,
    required this.initialMonth,
  });

  static const List<String> _months = <String>[
    AppStrings.monthYearPickerDialogText1,
    AppStrings.monthYearPickerDialogText2,
    AppStrings.monthYearPickerDialogText3,
    AppStrings.monthYearPickerDialogText4,
    AppStrings.monthYearPickerDialogText5,
    AppStrings.monthYearPickerDialogText6,
    AppStrings.monthYearPickerDialogText7,
    AppStrings.monthYearPickerDialogText8,
    AppStrings.monthYearPickerDialogText9,
    AppStrings.monthYearPickerDialogText10,
    AppStrings.monthYearPickerDialogText11,
    AppStrings.monthYearPickerDialogText12,
  ];

  @override
  Widget build(BuildContext context) {
    int selectedYear = initialYear;
    int selectedMonth = initialMonth;

    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setModalState) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.r20.r),
          ),
          backgroundColor: ColorManager.surface,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p16.w,
              vertical: AppPadding.p18.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      AppStrings.monthYearPickerDialogText13,
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                    Icon(
                      Icons.calendar_month_rounded,
                      color: ColorManager.primary,
                      size: AppSize.s22.r,
                    ),
                  ],
                ),
                SizedBox(height: AppSize.s14.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p8.w,
                    vertical: AppPadding.p4.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      IconButton(
                        icon: Icon(
                          Icons.chevron_left_rounded,
                          color: ColorManager.primary,
                          size: AppSize.s24.r,
                        ),
                        onPressed: () {
                          setModalState(() {
                            selectedYear--;
                          });
                        },
                        tooltip: AppStrings.monthYearPickerDialogText14,
                      ),
                      Text(
                        '$selectedYear',
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s16,
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.chevron_right_rounded,
                          color: ColorManager.primary,
                          size: AppSize.s24.r,
                        ),
                        onPressed: () {
                          setModalState(() {
                            selectedYear++;
                          });
                        },
                        tooltip: AppStrings.monthYearPickerDialogText15,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSize.s14.h),
                Column(
                  children: List<Widget>.generate(4, (int row) {
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: row < AppPadding.p3 ? AppPadding.p8.h : 0,
                      ),
                      child: Row(
                        children: List<Widget>.generate(3, (int col) {
                          final int index = row * 3 + col;
                          final int monthNumber = index + 1;
                          final bool isSelected = monthNumber == selectedMonth;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: col < AppPadding.p2 ? AppPadding.p8.w : 0,
                              ),
                              child: GestureDetector(
                                onTap: () {
                                  setModalState(() {
                                    selectedMonth = monthNumber;
                                  });
                                },
                                child: AspectRatio(
                                  aspectRatio: 2.2,
                                  child: AnimatedContainer(
                                    duration: AppDuration.d150,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? ColorManager.primary
                                          : ColorManager.surfaceVariant,
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.r10.r,
                                      ),
                                      border: Border.all(
                                        color: isSelected
                                            ? ColorManager.primary
                                            : ColorManager.border.withAlpha(80),
                                        width: isSelected ? 1.5 : 1.0,
                                      ),
                                      boxShadow: isSelected
                                          ? <BoxShadow>[
                                              BoxShadow(
                                                color: ColorManager.primary
                                                    .withAlpha(60),
                                                blurRadius: AppSize.s6,
                                                offset: const Offset(0, 2),
                                              ),
                                            ]
                                          : null,
                                    ),
                                    child: Text(
                                      _months[index],
                                      textAlign: TextAlign.center,
                                      style: isSelected
                                          ? getBoldStyle(
                                              color: ColorManager.white,
                                              fontSize: FontSize.s11,
                                            )
                                          : getMediumStyle(
                                              color: ColorManager.textPrimary,
                                              fontSize: FontSize.s11,
                                            ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  }),
                ),
                SizedBox(height: AppSize.s18.h),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppRadius.r12.r,
                            ),
                          ),
                          side: const BorderSide(color: ColorManager.border),
                          padding: EdgeInsets.symmetric(
                            vertical: AppPadding.p10.h,
                          ),
                        ),
                        child: Text(
                          AppStrings.cancel,
                          style: getSemiBoldStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s13,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: AppSize.s10.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop<Map<String, int>>(
                            <String, int>{
                              'year': selectedYear,
                              'month': selectedMonth,
                            },
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorManager.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppRadius.r12.r,
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            vertical: AppPadding.p10.h,
                          ),
                        ),
                        child: Text(
                          AppStrings.confirm,
                          style: getBoldStyle(
                            color: ColorManager.white,
                            fontSize: FontSize.s13,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
