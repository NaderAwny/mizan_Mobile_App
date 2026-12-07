// ─────────────────────────────────────────────────────────────
// StatisticsView — Mizan design system & Figma Node #3:382 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_cubit.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';
import 'package:mizan/presentation/statistics/widgets/statistics_sections.dart';
import 'package:mizan/presentation/statistics/widgets/month_year_picker_dialog.dart';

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
        builder: (BuildContext ctx) => MonthYearPickerDialog(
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
                    onTabSelected: (int index) =>
                        _onTabSelected(context, index),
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
