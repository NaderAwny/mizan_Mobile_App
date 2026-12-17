// ─────────────────────────────────────────────────────────────
// InstallmentSummaryGrid — 2x2 Performance-Optimized Grid
// Mizan Design System — Figma Node #3:300 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/installments_dashboard_model/installments_dashboard_model.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/installments/widgets/summary_card.dart';

class InstallmentSummaryGrid extends StatelessWidget {
  final InstallmentsDashboardModel data;

  const InstallmentSummaryGrid({super.key, required this.data});

  String _getUpcomingSubtitle() {
    for (final InstallmentPlanModel p in data.plans) {
      if (!p.isOverdue && !p.isDueToday && p.nextDueDate.isNotEmpty) {
        return '${AppStrings.earliestDueDatePrefix} ${InstallmentFormatters.formatArabicDate(p.nextDueDate)}';
      }
    }
    return AppStrings.upcomingInstallmentsPeriod;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          children: <Widget>[
            // 1. Overdue Card (متأخر)
            Expanded(
              child: SummaryCard(
                title: AppStrings.overdueStatus,
                amount: data.totalOverdueAmount,
                subtitle: AppStrings.mustPayToday,
                iconPath: IconAssets.alertTriangle,
                accentColor: ColorManager.error,
                containerColor: ColorManager.errorContainer,
              ),
            ),
            SizedBox(width: AppSize.s12.w),
            // 2. Due Today Card (مستحق اليوم)
            Expanded(
              child: SummaryCard(
                title: AppStrings.dueTodayStatus,
                amount: data.totalDueTodayAmount,
                subtitle: AppStrings.mustPayBeforeEndOfDay,
                iconPath: IconAssets.alarmClock,
                accentColor: ColorManager.secondary,
                containerColor: ColorManager.lightSecondary,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSize.s12.h),
        Row(
          children: <Widget>[
            // 3. Upcoming Card (قادم)
            Expanded(
              child: SummaryCard(
                title: AppStrings.upcomingStatus,
                amount: data.totalUpcomingAmount,
                subtitle: _getUpcomingSubtitle(),
                iconPath: IconAssets.calendarSync,
                accentColor: ColorManager.primary,
                containerColor: ColorManager.lightPrimary,
              ),
            ),
            SizedBox(width: AppSize.s12.w),
            // 4. Paid Card (تم تحصيله)
            Expanded(
              child: SummaryCard(
                title: AppStrings.paidStatus,
                amount: data.totalPaidAmount,
                subtitle: AppStrings.duringCurrentMonth,
                iconPath: IconAssets.checkCheck,
                accentColor: ColorManager.success,
                containerColor: ColorManager.successContainer,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
