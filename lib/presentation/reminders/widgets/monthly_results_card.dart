import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/monthly_results_cubit/monthly_results_cubit.dart';
import 'package:mizan/presentation/reminders/monthly_results_cubit/monthly_results_state.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/widgets/month_year_picker_dialog.dart';

/// كارت تقرير نتيجة ميزان الشهري — في شاشة التقارير
class MonthlyResultsCard extends StatelessWidget {
  const MonthlyResultsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MonthlyResultsCubit>.value(
      value: getIt<MonthlyResultsCubit>()..load(),
      child: const _MonthlyResultsCardBody(),
    );
  }
}

class _MonthlyResultsCardBody extends StatelessWidget {
  const _MonthlyResultsCardBody();

  static final NumberFormat _amountFormat = NumberFormat('#,##0.##');

  Future<void> _changeMonth(BuildContext context) async {
    final MonthlyResultsCubit cubit = context.read<MonthlyResultsCubit>();
    final DateTime now = DateTime.now();
    final Map<String, int>? result = await showDialog<Map<String, int>>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext ctx) => MonthYearPickerDialog(
        initialYear: cubit.state.year == 0 ? now.year : cubit.state.year,
        initialMonth: cubit.state.month == 0 ? now.month : cubit.state.month,
      ),
    );
    if (result != null && context.mounted) {
      await cubit.load(year: result['year'], month: result['month']);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MonthlyResultsCubit, MonthlyResultsState>(
      builder: (BuildContext context, MonthlyResultsState state) {
        final MonthlyResultsReport? report = state.data;
        final FlowState? flowState = state.flowState;
        final bool isLoading =
            flowState is LoadingState &&
            flowState.stateRendererType ==
                StateRendererType.fullScreenLoadingState;
        final bool isError = flowState is ErrorState;
        final bool isEmpty = flowState is EmptyState;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppPadding.p16.r),
          decoration: BoxDecoration(
            color: ColorManager.surfaceVariant,
            borderRadius: BorderRadius.circular(AppRadius.r16.r),
            border: Border.all(color: ColorManager.border, width: AppSize.s1),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          AppStrings.monthlyResultsTitle,
                          style: getBoldStyle(
                            color: ColorManager.textPrimary,
                            fontSize: FontSize.s14,
                          ),
                        ),
                        SizedBox(height: AppSize.s2.h),
                        Text(
                          AppStrings.monthlyResultsSubtitle,
                          style: getRegularStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => _changeMonth(context),
                    icon: Icon(
                      Icons.calendar_month_rounded,
                      size: AppSize.s16.r,
                      color: ColorManager.primary,
                    ),
                    label: Text(
                      state.year == 0
                          ? AppStrings.monthlyResultsChangeMonth
                          : '${state.month}/${state.year}',
                      style: getBoldStyle(
                        color: ColorManager.primary,
                        fontSize: FontSize.s12,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSize.s12.h),
              if (isLoading)
                const Center(child: CircularProgressIndicator())
              else if (isError)
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        (flowState as ErrorState).message,
                        style: getRegularStyle(
                          color: ColorManager.error,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () =>
                          context.read<MonthlyResultsCubit>().load(),
                      child: Text(
                        AppStrings.retry,
                        style: getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    ),
                  ],
                )
              else if (isEmpty || report == null)
                Text(
                  AppStrings.monthlyResultsEmpty,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12,
                  ),
                )
              else ...<Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _Metric(
                        value: '${report.remindersSent}',
                        label: AppStrings.mizanResultsSentSuffix,
                      ),
                    ),
                    Expanded(
                      child: _Metric(
                        value:
                            '${_amountFormat.format(report.collectedAfterReminder)} ${AppStrings.currencyEgp}',
                        label: AppStrings.mizanResultsCollectedSuffix,
                      ),
                    ),
                    Expanded(
                      child: _Metric(
                        value: '${report.installmentsPaidAfterReminder}',
                        label: AppStrings.mizanResultsPaidSuffix,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: AppSize.s12.h),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _Metric(
                        value: '${report.overdueCount}',
                        label: AppStrings.monthlyResultsOverdueSuffix,
                        color: ColorManager.warning,
                      ),
                    ),
                    Expanded(
                      child: _Metric(
                        value:
                            '${_amountFormat.format(report.overdueAmount)} ${AppStrings.currencyEgp}',
                        label: AppStrings.monthlyResultsOverdueAmountSuffix,
                        color: ColorManager.warning,
                      ),
                    ),
                    if (report.suggestedFee != null)
                      Expanded(
                        child: _Metric(
                          value:
                              '${_amountFormat.format(report.suggestedFee)} ${AppStrings.currencyEgp}',
                          label: AppStrings.monthlyResultsSuggestedFee,
                        ),
                      ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _Metric extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _Metric({
    required this.value,
    required this.label,
    this.color = ColorManager.brandGreen,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          value,
          style: getBoldStyle(color: color, fontSize: FontSize.s16),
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
