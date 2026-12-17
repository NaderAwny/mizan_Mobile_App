import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/reminders/reminders_cubit/reminders_cubit.dart';
import 'package:mizan/presentation/reminders/reminders_cubit/reminders_state.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// كارت "نتيجة ميزان" في الهوم — يفتح شاشة تذكيرات النهاردة
class MizanResultsCard extends StatelessWidget {
  const MizanResultsCard({super.key});

  static final NumberFormat _amountFormat = NumberFormat('#,##0.##');

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemindersCubit>.value(
      value: getIt<RemindersCubit>()..getResultsReport(),
      child: BlocBuilder<RemindersCubit, RemindersState>(
        buildWhen: (RemindersState p, RemindersState c) =>
            p.results != c.results,
        builder: (BuildContext context, RemindersState state) {
          final ResultsReport? results = state.results;
          return Material(
            color: ColorManager.transparent,
            child: InkWell(
              onTap: () => context.push(Routes.remindersRoute),
              borderRadius: BorderRadius.circular(AppRadius.r16.r),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(AppPadding.p16.r),
                decoration: BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  borderRadius: BorderRadius.circular(AppRadius.r16.r),
                  border: Border.all(
                    color: ColorManager.border,
                    width: AppSize.s1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Icon(
                          Icons.trending_up_rounded,
                          color: ColorManager.brandGreen,
                          size: AppSize.s20.r,
                        ),
                        SizedBox(width: AppSize.s8.w),
                        Expanded(
                          child: Text(
                            AppStrings.mizanResultsTitle,
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s14,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.arrow_back_ios_rounded,
                          color: ColorManager.textTertiary,
                          size: AppSize.s14.r,
                        ),
                      ],
                    ),
                    SizedBox(height: AppSize.s4.h),
                    Text(
                      AppStrings.mizanResultsSubtitle,
                      style: getRegularStyle(
                        color: ColorManager.textSecondary,
                        fontSize: FontSize.s12,
                      ),
                    ),
                    SizedBox(height: AppSize.s12.h),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: _ResultMetric(
                            value: '${results?.remindersSent ?? 0}',
                            label: AppStrings.mizanResultsSentSuffix,
                          ),
                        ),
                        Expanded(
                          child: _ResultMetric(
                            value:
                                '${_amountFormat.format(results?.collectedAfterReminder ?? 0)} ${AppStrings.currencyEgp}',
                            label: AppStrings.mizanResultsCollectedSuffix,
                          ),
                        ),
                        Expanded(
                          child: _ResultMetric(
                            value:
                                '${results?.installmentsPaidAfterReminder ?? 0}',
                            label: AppStrings.mizanResultsPaidSuffix,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSize.s8.h),
                    Text(
                      AppStrings.mizanResultsTapHint,
                      style: getRegularStyle(
                        color: ColorManager.textTertiary,
                        fontSize: FontSize.s11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ResultMetric extends StatelessWidget {
  final String value;
  final String label;

  const _ResultMetric({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          value,
          style: getBoldStyle(
            color: ColorManager.brandGreen,
            fontSize: FontSize.s16,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: AppSize.s2.h),
        Text(
          label,
          style: getRegularStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s11,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
