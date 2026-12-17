import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:mizan/app/date_utils.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';

abstract final class StatisticsFormatters {
  static final NumberFormat amountFormat = NumberFormat('#,##0.##');

  static const List<String> arabicMonths = <String>[
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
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
      subtitle = 'تقرير يوم: ${state.selectedDate}';
    } else if (state.isMonthlyMode && state.selectedMonthYear != null) {
      subtitle =
          'تقرير شهر: ${StatisticsFormatters.formatMonthYearDisplay(state.selectedMonthYear!)}';
    } else {
      subtitle = 'تقرير اليوم الحالي';
    }

    final bool canPop = Navigator.canPop(context);

    return AppBar(
      backgroundColor: ColorManager.surface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      leading: Padding(
        padding: EdgeInsets.all(8.r),
        child: Container(
          decoration: BoxDecoration(
            color: ColorManager.surfaceVariant,
            shape: BoxShape.circle,
            border: Border.all(color: ColorManager.border, width: 1),
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(
              canPop
                  ? Icons.arrow_forward_ios_rounded
                  : Icons.notifications_none_rounded,
              color: ColorManager.textPrimary,
              size: 18.r,
            ),
            onPressed: () {
              if (canPop) {
                Navigator.pop(context);
              } else {
                Navigator.pushNamed(context, Routes.notificationsRoute);
              }
            },
          ),
        ),
      ),
      title: Column(
        children: <Widget>[
          Text(
            'التقارير والإحصائيات',
            style: getBoldStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s16,
            ),
          ),
          SizedBox(height: 2.h),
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
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.border, width: 1),
            ),
            child: IconButton(
              icon: Icon(
                state.selectedTabIndex == 1
                    ? Icons.calendar_month_rounded
                    : Icons.event_available_rounded,
                color: ColorManager.primary,
                size: 20.r,
              ),
              onPressed: state.selectedTabIndex == 1
                  ? onOpenMonthPicker
                  : onOpenDatePicker,
              tooltip: state.selectedTabIndex == 1
                  ? 'اختيار شهر محدد'
                  : 'اختيار يوم محدد',
            ),
          ),
        ),
      ],
    );
  }
}

class StatisticsFilterTabs extends StatelessWidget {
  static const List<String> _tabs = <String>['يوم محدد', 'شهر محدد', 'اليوم'];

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
        padding: EdgeInsets.all(4.r),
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
                  padding: EdgeInsets.symmetric(vertical: 9.h),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorManager.primary
                        : ColorManager.transparent,
                    borderRadius: AppBorderRadius.r12,
                    boxShadow: isSelected
                        ? <BoxShadow>[
                            BoxShadow(
                              color: ColorManager.primary.withAlpha(50),
                              blurRadius: 8,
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
                          size: 14.r,
                          color: isSelected
                              ? ColorManager.white
                              : ColorManager.textSecondary,
                        ),
                        SizedBox(width: 4.w),
                      ] else if (index == 1) ...<Widget>[
                        Icon(
                          Icons.calendar_month_rounded,
                          size: 14.r,
                          color: isSelected
                              ? ColorManager.white
                              : ColorManager.textSecondary,
                        ),
                        SizedBox(width: 4.w),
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
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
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
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: ColorManager.primary,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.edit_calendar_rounded,
                      size: 12.r,
                      color: ColorManager.white,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'تغيير اليوم',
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
            SizedBox(width: 6.w),
            Icon(
              Icons.calendar_today_rounded,
              size: 14.r,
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
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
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
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: ColorManager.primary,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.calendar_month_rounded,
                      size: 12.r,
                      color: ColorManager.white,
                    ),
                    SizedBox(width: 4.w),
                    Text(
                      'تغيير الشهر',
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
                'بيانات شهر: ${StatisticsFormatters.formatMonthYearDisplay(monthYear)}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getSemiBoldStyle(
                  color: ColorManager.primary,
                  fontSize: FontSize.s12,
                ),
              ),
            ),
            SizedBox(width: 6.w),
            Icon(
              Icons.date_range_rounded,
              size: 14.r,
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
                  SizedBox(height: 6.h),
                  StatisticsKpiCards(data: data),
                  SizedBox(height: 12.h),
                  StatisticsNetBanner(data: data),
                  SizedBox(height: 14.h),
                  StatisticsCostStructure(data: data),
                  SizedBox(height: 14.h),
                ],
              ),
            ),
          ),
          StatisticsActivePartnersSliver(data: data),
          SliverToBoxAdapter(child: SizedBox(height: 36.h)),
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
        _KpiCard(
          label: 'إجمالي التداول',
          amount: totalTurnover,
          badgeLabel: 'إجمالي التداول',
          isPositive: true,
        ),
        SizedBox(height: 10.h),
        Row(
          children: <Widget>[
            Expanded(
              child: _KpiCard(
                label: 'إجمالي الإيرادات',
                amount: totalSales,
                badgeLabel: 'المبيعات',
                isPositive: true,
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: _KpiCard(
                label: 'إجمالي المصروفات',
                amount: totalPurchases,
                badgeLabel: 'المشتريات',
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

    final Color netColor =
        isSurplus ? ColorManager.success : ColorManager.error;
    final Color netBg =
        isSurplus ? ColorManager.successContainer : ColorManager.errorContainer;
    final String formattedNet =
        StatisticsFormatters.amountFormat.format(netAmount.abs());

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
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
                'عدد العمليات',
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s11,
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(
                    Icons.receipt_long_rounded,
                    size: 16.r,
                    color: ColorManager.primary,
                  ),
                  SizedBox(width: 4.w),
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
          Container(height: 36.h, width: 1, color: ColorManager.border),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 6.w,
                      vertical: 2.h,
                    ),
                    decoration: BoxDecoration(
                      color: netBg,
                      borderRadius: BorderRadius.circular(AppRadius.r8.r),
                    ),
                    child: Text(
                      isSurplus ? 'فائض ربحي' : 'عجز مالي',
                      style: getSemiBoldStyle(
                        color: netColor,
                        fontSize: FontSize.s10,
                      ),
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    'الصافي',
                    style: getRegularStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s11,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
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
              'تحليل هيكل التكاليف',
              style: getSemiBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s14,
              ),
            ),
          ),
          SizedBox(height: 16.h),
          if (totalTurnover > 0) ...<Widget>[
            _CostBar(
              label: 'المبيعات والإيرادات',
              pct: salesPct,
              amount: totalSales,
              color: ColorManager.primary,
            ),
            SizedBox(height: 14.h),
            _CostBar(
              label: 'المشتريات والمصروفات',
              pct: purchasesPct,
              amount: totalPurchases,
              color: ColorManager.secondary,
            ),
          ] else ...<Widget>[
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: Text(
                  'لا توجد حركات مالية مسجلة لهذه الفترة',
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
                              horizontal: 8.w,
                              vertical: 3.h,
                            ),
                            decoration: BoxDecoration(
                              color: ColorManager.surfaceVariant,
                              borderRadius: BorderRadius.circular(
                                AppRadius.r8.r,
                              ),
                            ),
                            child: Text(
                              '${txns.length} معاملة',
                              style: getMediumStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s11,
                              ),
                            ),
                          ),
                        Text(
                          'الشركاء الأكثر نشاطاً',
                          style: getSemiBoldStyle(
                            color: ColorManager.textPrimary,
                            fontSize: FontSize.s14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1, color: ColorManager.border),
                ],
              ),
            ),
            if (txns.isEmpty)
              const SliverToBoxAdapter(child: _EmptyStatisticsTransactions())
            else
              SliverList.separated(
                itemCount: txns.length,
                separatorBuilder: (BuildContext context, int index) => Divider(
                  height: 1,
                  indent: 16.w,
                  endIndent: 16.w,
                  color: ColorManager.border.withAlpha(80),
                ),
                itemBuilder: (BuildContext ctx, int index) {
                  final TransactionStatisticsModel tx = txns[index];
                  return _TransactionPartnerRow(
                    key: ValueKey<String>(
                      tx.id.isNotEmpty ? tx.id : 'stat_txn_$index',
                    ),
                    txn: tx,
                    onTap: () {
                      final String id = tx.id;
                      if (id.isNotEmpty) {
                        Navigator.pushNamed(
                          context,
                          Routes.transactionDetailsRoute,
                          arguments: id,
                        );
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

class _EmptyStatisticsTransactions extends StatelessWidget {
  const _EmptyStatisticsTransactions();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: AppPadding.p28.h,
        horizontal: AppPadding.p16.w,
      ),
      child: Column(
        children: <Widget>[
          Container(
            width: 48.r,
            height: 48.r,
            decoration: const BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.receipt_long_outlined,
              size: 24.r,
              color: ColorManager.textTertiary,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            'لا توجد معاملات مسجلة في هذه الفترة',
            style: getMediumStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s13,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          Text(
            'اختر يوماً أو فترة أخرى لعرض العمليات والتقارير',
            style: getRegularStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.amount,
    required this.badgeLabel,
    required this.isPositive,
  });

  final String label;
  final double amount;
  final String badgeLabel;
  final bool isPositive;

  @override
  Widget build(BuildContext context) {
    final Color valueColor =
        isPositive ? ColorManager.success : ColorManager.error;
    final Color bgColor = isPositive
        ? ColorManager.successContainer
        : ColorManager.errorContainer;
    final IconData arrowIcon =
        isPositive ? Icons.north_east_rounded : Icons.south_west_rounded;
    final String formatted = StatisticsFormatters.amountFormat.format(amount);

    return Container(
      padding: EdgeInsets.all(AppPadding.p14.r),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: AppBorderRadius.r20,
        boxShadow: const <BoxShadow>[AppShadows.cardShadow],
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Container(
                width: 32.r,
                height: 32.r,
                decoration: BoxDecoration(
                  color: bgColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(arrowIcon, size: 16.r, color: valueColor),
              ),
              Expanded(
                child: Text(
                  label,
                  textAlign: TextAlign.end,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Text(
            '$formatted EGP',
            style: getBoldStyle(color: valueColor, fontSize: FontSize.s16),
            textAlign: TextAlign.end,
            textDirection: TextDirection.ltr,
          ),
          SizedBox(height: 6.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      isPositive
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      size: 9.r,
                      color: valueColor,
                    ),
                    SizedBox(width: 3.w),
                    Text(
                      badgeLabel,
                      style: getSemiBoldStyle(
                        color: valueColor,
                        fontSize: FontSize.s9,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CostBar extends StatelessWidget {
  const _CostBar({
    required this.label,
    required this.pct,
    required this.amount,
    required this.color,
  });

  final String label;
  final int pct;
  final double amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final String formattedAmount =
        StatisticsFormatters.amountFormat.format(amount);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Flexible(
              child: Text(
                '$pct% ($formattedAmount EGP)',
                style: getSemiBoldStyle(color: color, fontSize: FontSize.s11),
                textDirection: TextDirection.ltr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: 8.w),
            Flexible(
              child: Text(
                label,
                style: getMediumStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        ClipRRect(
          borderRadius: AppBorderRadius.r100,
          child: LinearProgressIndicator(
            value: (pct / 100).clamp(0.0, 1.0),
            minHeight: 7.h,
            backgroundColor: ColorManager.surfaceVariant,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _TransactionPartnerRow extends StatelessWidget {
  const _TransactionPartnerRow({
    super.key,
    required this.txn,
    required this.onTap,
  });

  final TransactionStatisticsModel txn;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final String name = txn.contactName.isNotEmpty
        ? txn.contactName
        : (txn.partyName.isNotEmpty ? txn.partyName : 'غير محدد');
    final String initial = name.isNotEmpty ? name[0] : '؟';
    final String amount =
        StatisticsFormatters.amountFormat.format(txn.amount);
    final String opType = txn.operationType.toLowerCase();
    final bool isSale = opType.contains('sale') || opType.contains('بيع');
    final Color amountColor = isSale ? ColorManager.success : ColorManager.error;

    final String typeArabic = isSale ? 'بيع' : 'شراء';
    final String paymentMethodStr = translatePaymentMethod(txn.paymentMethod);
    final String dateStr;
    if (txn.operationDate.isNotEmpty) {
      dateStr = formatDate(parseBusinessDate(txn.operationDate));
    } else if (txn.createdAt.isNotEmpty) {
      dateStr = formatDate(parseServerTime(txn.createdAt));
    } else {
      dateStr = '';
    }

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p16.w,
          vertical: AppPadding.p12.h,
        ),
        child: Row(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  '${isSale ? '+' : '-'}$amount EGP',
                  style: getBoldStyle(
                    color: amountColor,
                    fontSize: FontSize.s13,
                  ),
                  textDirection: TextDirection.ltr,
                ),
                SizedBox(height: 3.h),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: isSale
                        ? ColorManager.successContainer
                        : ColorManager.errorContainer,
                    borderRadius: BorderRadius.circular(AppRadius.r8.r),
                  ),
                  child: Text(
                    typeArabic,
                    style: getSemiBoldStyle(
                      color: amountColor,
                      fontSize: FontSize.s9,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    name,
                    style: getMediumStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: <Widget>[
                      if (paymentMethodStr.isNotEmpty) ...<Widget>[
                        Flexible(
                          child: Text(
                            paymentMethodStr,
                            style: getRegularStyle(
                              color: ColorManager.textTertiary,
                              fontSize: FontSize.s10,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (dateStr.isNotEmpty)
                          Text(
                            ' • ',
                            style: getRegularStyle(
                              color: ColorManager.textTertiary,
                              fontSize: FontSize.s10,
                            ),
                          ),
                      ],
                      if (dateStr.isNotEmpty)
                        Flexible(
                          child: Text(
                            dateStr,
                            style: getRegularStyle(
                              color: ColorManager.textTertiary,
                              fontSize: FontSize.s10,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(
                color: ColorManager.lightPrimary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorManager.primary.withAlpha(40),
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  initial,
                  style: getBoldStyle(
                    color: ColorManager.primary,
                    fontSize: FontSize.s14,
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
