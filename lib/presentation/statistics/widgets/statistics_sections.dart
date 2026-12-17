import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';
import 'package:mizan/presentation/statistics/widgets/cost_bar.dart';
import 'package:mizan/presentation/statistics/widgets/empty_statistics_transactions.dart';
import 'package:mizan/presentation/statistics/widgets/kpi_card.dart';
import 'package:mizan/presentation/statistics/widgets/transaction_partner_row.dart';
import 'package:mizan/presentation/reminders/widgets/monthly_results_card.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

abstract final class StatisticsFormatters {
  static final NumberFormat amountFormat = NumberFormat('#,##0.##');

  static const List<String> arabicMonths = <String>[
    AppStrings.transactionItemTileText9,
    AppStrings.transactionItemTileText10,
    AppStrings.transactionItemTileText11,
    AppStrings.transactionItemTileText12,
    AppStrings.transactionItemTileText13,
    AppStrings.transactionItemTileText14,
    AppStrings.transactionItemTileText15,
    AppStrings.transactionItemTileText16,
    AppStrings.transactionItemTileText17,
    AppStrings.transactionItemTileText18,
    AppStrings.transactionItemTileText19,
    AppStrings.transactionItemTileText20,
  ];

  static String formatMonthYearDisplay(String raw) {
    final List<String> parts = raw.split('-');
    if (parts.length == 2) {
      final String year = parts[0];
      final int monthInt = int.tryParse(parts[1]) ?? 1;
      if (monthInt >= 1 && monthInt <= 12) {
        final String monthName = arabicMonths[monthInt - 1];
        return '$monthName $year (شهر $monthInt)';
      }
    }
    return raw;
  }
}

class StatisticsAppBar extends StatelessWidget {
  final StatisticsState state;
  final VoidCallback onOpenMonthPicker;
  final VoidCallback onOpenDatePicker;

  const StatisticsAppBar({
    super.key,
    required this.state,
    required this.onOpenMonthPicker,
    required this.onOpenDatePicker,
  });

  @override
  Widget build(BuildContext context) {
    final String subtitle;
    if (state.selectedDate != null) {
      subtitle = AppStrings.statisticsSectionsText1(state.selectedDate);
    } else if (state.isMonthlyMode && state.selectedMonthYear != null) {
      subtitle = AppStrings.statisticsSectionsText2(
        StatisticsFormatters.formatMonthYearDisplay(state.selectedMonthYear!),
      );
    } else {
      subtitle = AppStrings.statisticsSectionsText3;
    }

    final bool canPop = context.canPop();

    return AppBar(
      backgroundColor: ColorManager.surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: EdgeInsets.all(AppPadding.p8.r),
        child: Container(
          decoration: BoxDecoration(
            color: ColorManager.surfaceVariant,
            shape: BoxShape.circle,
            border: Border.all(color: ColorManager.border, width: AppSize.s1),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(
              canPop
                  ? Icons.arrow_forward_ios_rounded
                  : Icons.notifications_none_rounded,
              color: ColorManager.textPrimary,
              size: AppSize.s18.r,
            ),
            onPressed: () {
              if (canPop) {
                context.pop();
              } else {
                context.push(Routes.notificationsRoute);
              }
            },
          ),
        ),
      ),
      title: Column(
        children: <Widget>[
          Text(
            AppStrings.statisticsSectionsText4,
            style: getBoldStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s16,
            ),
          ),
          SizedBox(height: AppSize.s2.h),
          Text(
            subtitle,
            style: getRegularStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s11,
            ),
          ),
        ],
      ),
      actions: <Widget>[
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.p8.w),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.border, width: AppSize.s1),
            ),
            child: IconButton(
              icon: Icon(
                state.selectedTabIndex == 1
                    ? Icons.calendar_month_rounded
                    : Icons.event_available_rounded,
                color: ColorManager.primary,
                size: AppSize.s20.r,
              ),
              onPressed: state.selectedTabIndex == 1
                  ? onOpenMonthPicker
                  : onOpenDatePicker,
              tooltip: state.selectedTabIndex == 1
                  ? AppStrings.monthYearPickerDialogText13
                  : AppStrings.statisticsSectionsText5,
            ),
          ),
        ),
      ],
    );
  }
}

class StatisticsFilterTabs extends StatelessWidget {
  static const List<String> _tabs = <String>[
    AppStrings.statisticsSectionsText6,
    AppStrings.statisticsSectionsText7,
    AppStrings.notificationsToday,
  ];

  final int selectedTabIndex;
  final ValueChanged<int> onTabSelected;

  const StatisticsFilterTabs({
    super.key,
    required this.selectedTabIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p12.h,
      ),
      child: Container(
        padding: EdgeInsets.all(AppPadding.p4.r),
        decoration: BoxDecoration(
          color: ColorManager.surfaceVariant,
          borderRadius: AppBorderRadius.r16,
          border: Border.all(color: ColorManager.border.withAlpha(50)),
        ),
        child: Row(
          children: List<Widget>.generate(_tabs.length, (int index) {
            final bool isSelected = selectedTabIndex == index;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTabSelected(index),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: AppDuration.d200,
                  curve: Curves.easeInOut,
                  padding: EdgeInsets.symmetric(vertical: AppPadding.p9.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.primary
                        : ColorManager.transparent,
                    borderRadius: AppBorderRadius.r12,
                    boxShadow: isSelected
                        ? <BoxShadow>[
                            BoxShadow(
                              color: ColorManager.primary.withAlpha(50),
                              blurRadius: AppSize.s8,
                              offset: const Offset(0, 2),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      if (index == 0) ...<Widget>[
                        Icon(
                          Icons.event_available_rounded,
                          size: AppSize.s14.r,
                          color: isSelected
                              ? ColorManager.white
                              : ColorManager.textSecondary,
                        ),
                        SizedBox(width: AppSize.s4.w),
                      ] else if (index == 1) ...<Widget>[
                        Icon(
                          Icons.calendar_month_rounded,
                          size: AppSize.s14.r,
                          color: isSelected
                              ? ColorManager.white
                              : ColorManager.textSecondary,
                        ),
                        SizedBox(width: AppSize.s4.w),
                      ],
                      Text(
                        _tabs[index],
                        textAlign: TextAlign.center,
                        style: isSelected
                            ? getBoldStyle(
                                color: ColorManager.white,
                                fontSize: FontSize.s13,
                              )
                            : getMediumStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s13,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class StatisticsSelectedDateBanner extends StatelessWidget {
  final String date;
  final VoidCallback onChangeDate;

  const StatisticsSelectedDateBanner({
    super.key,
    required this.date,
    required this.onChangeDate,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppPadding.p16.w,
        0,
        AppPadding.p16.w,
        AppPadding.p8.h,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p14.w,
          vertical: AppPadding.p8.h,
        ),
        decoration: BoxDecoration(
          color: ColorManager.primary.withAlpha(15),
          borderRadius: AppBorderRadius.r12,
          border: Border.all(color: ColorManager.primary.withAlpha(40)),
        ),
        child: Row(
          children: <Widget>[
            InkWell(
              onTap: onChangeDate,
              borderRadius: BorderRadius.circular(AppRadius.r8.r),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p8.w,
                  vertical: AppPadding.p4.h,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.primary,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.edit_calendar_rounded,
                      size: AppSize.s12.r,
                      color: ColorManager.white,
                    ),
                    SizedBox(width: AppSize.s4.w),
                    Text(
                      AppStrings.statisticsSectionsText8,
                      style: getSemiBoldStyle(
                        color: ColorManager.white,
                        fontSize: FontSize.s10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Text(
              'بيانات يوم: $date',
              style: getSemiBoldStyle(
                color: ColorManager.primary,
                fontSize: FontSize.s12,
              ),
            ),
            SizedBox(width: AppSize.s6.w),
            Icon(
              Icons.calendar_today_rounded,
              size: AppSize.s14.r,
              color: ColorManager.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class StatisticsSelectedMonthBanner extends StatelessWidget {
  final String monthYear;
  final VoidCallback onChangeMonth;

  const StatisticsSelectedMonthBanner({
    super.key,
    required this.monthYear,
    required this.onChangeMonth,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppPadding.p16.w,
        0,
        AppPadding.p16.w,
        AppPadding.p8.h,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p14.w,
          vertical: AppPadding.p8.h,
        ),
        decoration: BoxDecoration(
          color: ColorManager.primary.withAlpha(15),
          borderRadius: AppBorderRadius.r12,
          border: Border.all(color: ColorManager.primary.withAlpha(40)),
        ),
        child: Row(
          children: <Widget>[
            InkWell(
              onTap: onChangeMonth,
              borderRadius: BorderRadius.circular(AppRadius.r8.r),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p8.w,
                  vertical: AppPadding.p4.h,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.primary,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.calendar_month_rounded,
                      size: AppSize.s12.r,
                      color: ColorManager.white,
                    ),
                    SizedBox(width: AppSize.s4.w),
                    Text(
                      AppStrings.statisticsSectionsText9,
                      style: getSemiBoldStyle(
                        color: ColorManager.white,
                        fontSize: FontSize.s10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Flexible(
              child: Text(
                AppStrings.statisticsSectionsText10(
                  StatisticsFormatters.formatMonthYearDisplay(monthYear),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getSemiBoldStyle(
                  color: ColorManager.primary,
                  fontSize: FontSize.s12,
                ),
              ),
            ),
            SizedBox(width: AppSize.s6.w),
            Icon(
              Icons.date_range_rounded,
              size: AppSize.s14.r,
              color: ColorManager.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class StatisticsDashboardBody extends StatelessWidget {
  final StatisticsPageModel? data;
  final Future<void> Function() onRefresh;

  const StatisticsDashboardBody({
    super.key,
    required this.data,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: ColorManager.primary,
      backgroundColor: ColorManager.surface,
      child: CustomScrollView(
        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: <Widget>[
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  SizedBox(height: AppSize.s6.h),
                  StatisticsKpiCards(data: data),
                  SizedBox(height: AppSize.s12.h),
                  StatisticsNetBanner(data: data),
                  SizedBox(height: AppSize.s14.h),
                  const MonthlyResultsCard(),
                  SizedBox(height: AppSize.s14.h),
                  StatisticsCostStructure(data: data),
                  SizedBox(height: AppSize.s14.h),
                ],
              ),
            ),
          ),
          StatisticsActivePartnersSliver(data: data),
          SliverToBoxAdapter(child: SizedBox(height: AppSize.s36.h)),
        ],
      ),
    );
  }
}

class StatisticsKpiCards extends StatelessWidget {
  final StatisticsPageModel? data;

  const StatisticsKpiCards({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final double totalSales = (data?.totalSales ?? 0).toDouble();
    final double totalPurchases = (data?.totalPurchases ?? 0).toDouble();
    final double totalTurnover = totalPurchases + totalSales;

    return Column(
      children: <Widget>[
        KpiCard(
          label: AppStrings.statisticsSectionsText11,
          amount: totalTurnover,
          badgeLabel: AppStrings.statisticsSectionsText11,
          isPositive: true,
        ),
        SizedBox(height: AppSize.s10.h),
        Row(
          children: <Widget>[
            Expanded(
              child: KpiCard(
                label: AppStrings.statisticsSectionsText12,
                amount: totalSales,
                badgeLabel: AppStrings.sales,
                isPositive: true,
              ),
            ),
            SizedBox(width: AppSize.s12.w),
            Expanded(
              child: KpiCard(
                label: AppStrings.statisticsSectionsText13,
                amount: totalPurchases,
                badgeLabel: AppStrings.purchases,
                isPositive: false,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class StatisticsNetBanner extends StatelessWidget {
  final StatisticsPageModel? data;

  const StatisticsNetBanner({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final double totalSales = (data?.totalSales ?? 0).toDouble();
    final double totalPurchases = (data?.totalPurchases ?? 0).toDouble();
    final double netAmount = totalSales - totalPurchases;
    final bool isSurplus = netAmount >= 0;
    final int operationsCount = data?.operationsCount ?? 0;

    final Color netColor = isSurplus
        ? ColorManager.success
        : ColorManager.error;
    final Color netBg = isSurplus
        ? ColorManager.successContainer
        : ColorManager.errorContainer;
    final String formattedNet = StatisticsFormatters.amountFormat.format(
      netAmount.abs(),
    );

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p14.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: AppBorderRadius.r20,
        boxShadow: const <BoxShadow>[AppShadows.cardShadow],
        border: Border.all(color: ColorManager.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                AppStrings.totalTransactions,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s11,
                ),
              ),
              SizedBox(height: AppSize.s4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.receipt_long_rounded,
                    size: AppSize.s16.r,
                    color: ColorManager.primary,
                  ),
                  SizedBox(width: AppSize.s4.w),
                  Text(
                    '$operationsCount عملية',
                    style: getBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Container(
            height: AppSize.s36.h,
            width: AppSize.s1,
            color: ColorManager.border,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.p6.w,
                      vertical: AppPadding.p2.h,
                    ),
                    decoration: BoxDecoration(
                      color: netBg,
                      borderRadius: BorderRadius.circular(AppRadius.r8.r),
                    ),
                    child: Text(
                      isSurplus
                          ? AppStrings.statisticsSectionsText14
                          : AppStrings.statisticsSectionsText15,
                      style: getSemiBoldStyle(
                        color: netColor,
                        fontSize: FontSize.s10,
                      ),
                    ),
                  ),
                  SizedBox(width: AppSize.s6.w),
                  Text(
                    AppStrings.statisticsSectionsText16,
                    style: getRegularStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s11,
                    ),
                  ),
                ],
              ),
              SizedBox(height: AppSize.s4.h),
              Text(
                '${isSurplus ? '+' : '-'}$formattedNet EGP',
                style: getBoldStyle(color: netColor, fontSize: FontSize.s15),
                textDirection: TextDirection.ltr,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StatisticsCostStructure extends StatelessWidget {
  final StatisticsPageModel? data;

  const StatisticsCostStructure({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final double totalPurchases = (data?.totalPurchases ?? 0).toDouble();
    final double totalSales = (data?.totalSales ?? 0).toDouble();
    final double totalTurnover = totalPurchases + totalSales;

    final int salesPct = totalTurnover > 0
        ? ((totalSales / totalTurnover) * 100).round()
        : 0;
    final int purchasesPct = totalTurnover > 0
        ? ((totalPurchases / totalTurnover) * 100).round()
        : 0;

    return Container(
      padding: EdgeInsets.all(AppPadding.p16.r),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: AppBorderRadius.r20,
        boxShadow: const <BoxShadow>[AppShadows.cardShadow],
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Center(
            child: Text(
              AppStrings.statisticsSectionsText17,
              style: getSemiBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s14,
              ),
            ),
          ),
          SizedBox(height: AppSize.s16.h),
          if (totalTurnover > 0) ...<Widget>[
            CostBar(
              label: AppStrings.statisticsSectionsText18,
              pct: salesPct,
              amount: totalSales,
              color: ColorManager.primary,
            ),
            SizedBox(height: AppSize.s14.h),
            CostBar(
              label: AppStrings.statisticsSectionsText19,
              pct: purchasesPct,
              amount: totalPurchases,
              color: ColorManager.secondary,
            ),
          ] else ...<Widget>[
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppPadding.p12.h),
                child: Text(
                  AppStrings.statisticsSectionsText20,
                  style: getRegularStyle(
                    color: ColorManager.textTertiary,
                    fontSize: FontSize.s12,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class StatisticsActivePartnersSliver extends StatelessWidget {
  final StatisticsPageModel? data;

  const StatisticsActivePartnersSliver({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final List<TransactionStatisticsModel> txns =
        data?.transactions ?? const <TransactionStatisticsModel>[];

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
      sliver: DecoratedSliver(
        decoration: BoxDecoration(
          color: ColorManager.surface,
          borderRadius: AppBorderRadius.r20,
          boxShadow: const <BoxShadow>[AppShadows.cardShadow],
          border: Border.all(color: ColorManager.border),
        ),
        sliver: SliverMainAxisGroup(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppPadding.p16.w,
                      AppPadding.p16.h,
                      AppPadding.p16.w,
                      AppPadding.p8.h,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        if (txns.isNotEmpty)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppPadding.p8.w,
                              vertical: AppPadding.p3.h,
                            ),
                            decoration: BoxDecoration(
                              color: ColorManager.surfaceVariant,
                              borderRadius: BorderRadius.circular(
                                AppRadius.r8.r,
                              ),
                            ),
                            child: Text(
                              AppStrings.statisticsSectionsText21(txns.length),
                              style: getMediumStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s11,
                              ),
                            ),
                          ),
                        Text(
                          AppStrings.statisticsSectionsText22,
                          style: getSemiBoldStyle(
                            color: ColorManager.textPrimary,
                            fontSize: FontSize.s14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: AppSize.s1, color: ColorManager.border),
                ],
              ),
            ),
            if (txns.isEmpty)
              const SliverToBoxAdapter(child: EmptyStatisticsTransactions())
            else
              SliverList.separated(
                itemCount: txns.length,
                separatorBuilder: (BuildContext context, int index) => Divider(
                  height: AppSize.s1,
                  indent: AppSize.s16.w,
                  endIndent: AppSize.s16.w,
                  color: ColorManager.border.withAlpha(80),
                ),
                itemBuilder: (BuildContext ctx, int index) {
                  final TransactionStatisticsModel tx = txns[index];
                  return TransactionPartnerRow(
                    key: ValueKey<String>(
                      tx.id.isNotEmpty ? tx.id : 'stat_txn_$index',
                    ),
                    txn: tx,
                    onTap: () {
                      final String id = tx.id;
                      if (id.isNotEmpty) {
                        context.push(Routes.transactionDetailsRoute, extra: id);
                      }
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
