// ─────────────────────────────────────────────────────────────
// StatisticsView — Mizan design system & Figma Node #3:382 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mizan/app/di.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer_impl.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_cubit.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';
import 'package:mizan/presentation/statistics/widgets/statistics_sections.dart';

// ─── Entry Point ──────────────────────────────────────────────
class StatisticsView extends StatelessWidget {
  const StatisticsView({super.key});

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    return BlocProvider<StatisticsCubit>(
      create: (_) =>
          getIt<StatisticsCubit>()
            ..getMonthlyStatistics(now.year.toString(), now.month.toString()),
      child: const _StatisticsScreen(),
    );
  }
}

// ─── Screen ───────────────────────────────────────────────────
class _StatisticsScreen extends StatelessWidget {
  const _StatisticsScreen();

  static final DateFormat _apiDateFormat = DateFormat('yyyy-MM-dd');

  Future<void> _openDatePicker(BuildContext context) async {
    try {
      final StatisticsCubit cubit = context.read<StatisticsCubit>();
      DateTime initial = DateTime.now();
      if (cubit.state.selectedDate != null) {
        try {
          initial = _apiDateFormat.parse(cubit.state.selectedDate!);
        } catch (_) {}
      }

      final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: initial,
        firstDate: DateTime(2020),
        lastDate: DateTime.now(),
        locale: const Locale('ar'),
        builder: (BuildContext ctx, Widget? child) => Theme(
          data: Theme.of(ctx).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ColorManager.primary,
              onPrimary: ColorManager.white,
              surface: ColorManager.surface,
              onSurface: ColorManager.textPrimary,
            ),
            dialogTheme: DialogThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r20.r),
              ),
            ),
          ),
          child: child!,
        ),
      );

      if (picked != null && context.mounted) {
        final String formatted = _apiDateFormat.format(picked);
        cubit.getDailyStatistics(formatted, tabIndex: 0);
      }
    } catch (_) {}
  }

  Future<void> _openMonthPicker(BuildContext context) async {
    try {
      final StatisticsCubit cubit = context.read<StatisticsCubit>();
      int initialYear = DateTime.now().year;
      int initialMonth = DateTime.now().month;

      if (cubit.state.selectedMonthYear != null) {
        final List<String> parts = cubit.state.selectedMonthYear!.split('-');
        if (parts.length == 2) {
          initialYear = int.tryParse(parts[0]) ?? initialYear;
          initialMonth = int.tryParse(parts[1]) ?? initialMonth;
        }
      }

      final Map<String, int>? result = await showDialog<Map<String, int>>(
        context: context,
        barrierDismissible: true,
        builder: (BuildContext ctx) => _MonthYearPickerDialog(
          initialYear: initialYear,
          initialMonth: initialMonth,
        ),
      );

      if (result != null && context.mounted) {
        final String y = (result['year'] ?? initialYear).toString();
        final String m = (result['month'] ?? initialMonth).toString().padLeft(
          2,
          '0',
        );
        cubit.getMonthlyStatistics(y, m, tabIndex: 1);
      }
    } catch (_) {}
  }

  void _onTabSelected(BuildContext context, int index) {
    final StatisticsCubit cubit = context.read<StatisticsCubit>();

    if (index == 0) {
      _openDatePicker(context);
    } else if (index == 1) {
      cubit.selectTab(index);
      _openMonthPicker(context);
    } else {
      cubit.selectTab(index);
      final String todayStr = _apiDateFormat.format(DateTime.now());
      cubit.getDailyStatistics(todayStr, tabIndex: index);
    }
  }

  Future<void> _onRefresh(BuildContext context) async {
    final StatisticsCubit cubit = context.read<StatisticsCubit>();
    if (cubit.state.selectedDate != null) {
      await cubit.getDailyStatistics(cubit.state.selectedDate!);
    } else if (cubit.state.isMonthlyMode &&
        cubit.state.selectedMonthYear != null) {
      final List<String> parts = cubit.state.selectedMonthYear!.split('-');
      if (parts.length == 2) {
        await cubit.getMonthlyStatistics(parts[0], parts[1]);
      } else {
        final DateTime now = DateTime.now();
        await cubit.getMonthlyStatistics(
          now.year.toString(),
          now.month.toString(),
        );
      }
    } else {
      final DateTime now = DateTime.now();
      await cubit.getMonthlyStatistics(
        now.year.toString(),
        now.month.toString(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: BlocBuilder<StatisticsCubit, StatisticsState>(
          buildWhen: (StatisticsState prev, StatisticsState curr) =>
              prev.selectedDate != curr.selectedDate ||
              prev.isMonthlyMode != curr.isMonthlyMode ||
              prev.selectedMonthYear != curr.selectedMonthYear ||
              prev.selectedTabIndex != curr.selectedTabIndex,
          builder: (BuildContext context, StatisticsState state) =>
              StatisticsAppBar(
                state: state,
                onOpenMonthPicker: () => _openMonthPicker(context),
                onOpenDatePicker: () => _openDatePicker(context),
              ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            BlocBuilder<StatisticsCubit, StatisticsState>(
              buildWhen: (StatisticsState prev, StatisticsState curr) =>
                  prev.selectedTabIndex != curr.selectedTabIndex,
              builder: (BuildContext context, StatisticsState state) =>
                  StatisticsFilterTabs(
                    selectedTabIndex: state.selectedTabIndex,
                    onTabSelected: (int index) => _onTabSelected(context, index),
                  ),
            ),
            BlocBuilder<StatisticsCubit, StatisticsState>(
              buildWhen: (StatisticsState prev, StatisticsState curr) =>
                  prev.selectedDate != curr.selectedDate ||
                  prev.isMonthlyMode != curr.isMonthlyMode ||
                  prev.selectedMonthYear != curr.selectedMonthYear,
              builder: (BuildContext context, StatisticsState state) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (state.selectedDate != null)
                      StatisticsSelectedDateBanner(
                        date: state.selectedDate!,
                        onChangeDate: () => _openDatePicker(context),
                      ),
                    if (state.isMonthlyMode && state.selectedMonthYear != null)
                      StatisticsSelectedMonthBanner(
                        monthYear: state.selectedMonthYear!,
                        onChangeMonth: () => _openMonthPicker(context),
                      ),
                  ],
                );
              },
            ),
            Expanded(
              child: BlocBuilder<StatisticsCubit, StatisticsState>(
                buildWhen: (StatisticsState prev, StatisticsState curr) =>
                    prev.flowState != curr.flowState || prev.data != curr.data,
                builder: (BuildContext context, StatisticsState state) {
                  final Widget content = StatisticsDashboardBody(
                    data: state.data,
                    onRefresh: () => _onRefresh(context),
                  );
                  return state.flowState?.renderFullScreen(
                        context,
                        content: content,
                        onRetry: () => context.read<StatisticsCubit>().retry(),
                      ) ??
                      content;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Month & Year Picker Dialog (Without Days) ───────────────
class _MonthYearPickerDialog extends StatelessWidget {
  final int initialYear;
  final int initialMonth;

  const _MonthYearPickerDialog({
    required this.initialYear,
    required this.initialMonth,
  });

  static const List<String> _months = <String>[
    'يناير (1)',
    'فبراير (2)',
    'مارس (3)',
    'أبريل (4)',
    'مايو (5)',
    'يونيو (6)',
    'يوليو (7)',
    'أغسطس (8)',
    'سبتمبر (9)',
    'أكتوبر (10)',
    'نوفمبر (11)',
    'ديسمبر (12)',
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
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 18.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      'اختيار شهر محدد',
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                    Icon(
                      Icons.calendar_month_rounded,
                      color: ColorManager.primary,
                      size: 22.r,
                    ),
                  ],
                ),
                SizedBox(height: 14.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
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
                          size: 24.r,
                        ),
                        onPressed: () {
                          setModalState(() {
                            selectedYear--;
                          });
                        },
                        tooltip: 'السنة السابقة',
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
                          size: 24.r,
                        ),
                        onPressed: () {
                          setModalState(() {
                            selectedYear++;
                          });
                        },
                        tooltip: 'السنة التالية',
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 14.h),
                Column(
                  children: List<Widget>.generate(4, (int row) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: row < 3 ? 8.h : 0),
                      child: Row(
                        children: List<Widget>.generate(3, (int col) {
                          final int index = row * 3 + col;
                          final int monthNumber = index + 1;
                          final bool isSelected = monthNumber == selectedMonth;
                          return Expanded(
                            child: Padding(
                              padding: EdgeInsetsDirectional.only(
                                end: col < 2 ? 8.w : 0,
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
                                    duration: const Duration(milliseconds: 150),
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
                                                blurRadius: 6,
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
                SizedBox(height: 18.h),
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
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                        ),
                        child: Text(
                          'إلغاء',
                          style: getSemiBoldStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s13,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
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
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                        ),
                        child: Text(
                          'تأكيد',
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
