// ─────────────────────────────────────────────────────────────
// InstallmentPlanCard — Plan Card with Progress & Sub-Installments
// Mizan Design System — Figma Node #3:300 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/domain/model/installments_dashboard_model/installments_dashboard_model.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/presentation/installments/installments_dashboard/installments_dashboard_cubit.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_sheet.dart';
import 'package:mizan/presentation/installments/widgets/installment_row.dart';
import 'package:mizan/presentation/installments/widgets/plan_amount_metric.dart';

class InstallmentPlanCard extends StatelessWidget {
  final InstallmentPlanModel plan;
  final VoidCallback? onCall;

  const InstallmentPlanCard({super.key, required this.plan, this.onCall});

  void _onCardTap(BuildContext context) {
    if (plan.transactionId.isNotEmpty) {
      context
          .push(Routes.transactionDetailsRoute, extra: plan.transactionId)
          .then((_) {
            if (context.mounted) {
              context
                  .read<InstallmentsDashboardCubit>()
                  .getInstallmentsDashboard();
            }
          });
    }
  }

  void _onPayFirstUnpaid(BuildContext context) {
    final int unpaidIndex = plan.installments.indexWhere(
      (DashboardInstallmentModel inst) => !inst.isPaid,
    );
    if (unpaidIndex == -1) return;

    final DashboardInstallmentModel unpaid = plan.installments[unpaidIndex];
    showPayInstallmentSheet(
      context: context,
      installment: InstallmentbyidModel(
        id: unpaid.installmentId,
        installmentNumber: unpaidIndex + 1,
        amount: unpaid.amount,
        dueDate: unpaid.dueDate,
        isPaid: unpaid.isPaid,
        status: unpaid.status,
        paidAt: unpaid.paidAt,
      ),
      contactName: plan.contactName,
      totalInstallments: plan.totalInstallmentsCount,
      onSuccess: () {
        if (context.mounted) {
          context.read<InstallmentsDashboardCubit>().getInstallmentsDashboard();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final InstallmentStatusStyle statusStyle =
        InstallmentStatusHelper.getPlanStatusStyle(
          isOverdue: plan.isOverdue,
          isDueToday: plan.isDueToday,
          status: plan.status,
        );

    final bool hasUnpaid = plan.installments.any(
      (DashboardInstallmentModel inst) => !inst.isPaid,
    );

    return Container(
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r18.r),
        border: Border.all(
          color: plan.isOverdue
              ? ColorManager.error.withAlpha(120)
              : ColorManager.border,
          width: plan.isOverdue ? 1.5 : 1.0,
        ),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.c0A1C1816,
            blurRadius: AppSize.s12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: () => _onCardTap(context),
          borderRadius: BorderRadius.circular(AppRadius.r18.r),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // ── 1. Header: Avatar + Contact Info + Status Badge ──
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppPadding.p16.w,
                  AppPadding.p16.h,
                  AppPadding.p16.w,
                  AppPadding.p12.h,
                ),
                child: Row(
                  children: <Widget>[
                    // Initials Avatar
                    Container(
                      width: AppSize.s42.r,
                      height: AppSize.s42.r,
                      decoration: BoxDecoration(
                        color: ColorManager.lightPrimary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: ColorManager.primary.withAlpha(40),
                          width: AppSize.s1,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          InstallmentFormatters.getInitials(plan.contactName),
                          style: getBoldStyle(
                            color: ColorManager.primary,
                            fontSize: FontSize.s14,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: AppSize.s12.w),
                    // Contact Name & Phone
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            plan.contactName,
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s15,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (plan.phoneNumber.isNotEmpty) ...<Widget>[
                            SizedBox(height: AppSize.s2.h),
                            Text(
                              plan.phoneNumber,
                              style: getRegularStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s12,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    ),
                    SizedBox(width: AppSize.s8.w),
                    // Status Badge Chip
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppPadding.p10.w,
                        vertical: AppPadding.p4.h,
                      ),
                      decoration: BoxDecoration(
                        color: statusStyle.backgroundColor,
                        borderRadius: BorderRadius.circular(AppRadius.r999.r),
                        border: Border.all(
                          color: statusStyle.borderColor,
                          width: AppSize.s1,
                        ),
                      ),
                      child: Text(
                        statusStyle.label,
                        style: getBoldStyle(
                          color: statusStyle.textColor,
                          fontSize: FontSize.s11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Divider ──
              Divider(color: ColorManager.border, height: AppSize.s1.h),

              // ── 2. Amounts Summary & Progress Bar ──
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p16.w,
                  vertical: AppPadding.p12.h,
                ),
                child: Column(
                  children: <Widget>[
                    // 3 Financial metrics
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppPadding.p12.w,
                        vertical: AppPadding.p10.h,
                      ),
                      decoration: BoxDecoration(
                        color: ColorManager.surfaceVariant,
                        borderRadius: BorderRadius.circular(AppRadius.r12.r),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          PlanAmountMetric(
                            label: AppStrings.totalLabel,
                            amount: plan.totalAmount,
                            color: ColorManager.textPrimary,
                          ),
                          Container(
                            width: AppSize.s1.w,
                            height: AppSize.s26.h,
                            color: ColorManager.border,
                          ),
                          PlanAmountMetric(
                            label: AppStrings.paidLabel,
                            amount: plan.paidAmount.round(),
                            color: ColorManager.success,
                          ),
                          Container(
                            width: AppSize.s1.w,
                            height: AppSize.s26.h,
                            color: ColorManager.border,
                          ),
                          PlanAmountMetric(
                            label: AppStrings.remainingLabel,
                            amount: plan.remainingAmount,
                            color: ColorManager.primary,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: AppSize.s12.h),
                    // Progress Label & Track
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Text(
                          '${plan.paidInstallmentsCount} ${AppStrings.ofPayments} ${plan.totalInstallmentsCount} ${AppStrings.paymentsCountSuffix}',
                          style: getMediumStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s11,
                          ),
                        ),
                        Text(
                          '${(plan.progress * 100).toInt()}%',
                          style: getBoldStyle(
                            color: ColorManager.primary,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSize.s6.h),
                    // Custom Lightweight Progress Bar
                    Container(
                      width: double.infinity,
                      height: AppSize.s6.h,
                      decoration: BoxDecoration(
                        color: ColorManager.border,
                        borderRadius: BorderRadius.circular(AppRadius.r999.r),
                      ),
                      alignment: Alignment.centerRight,
                      child: FractionallySizedBox(
                        widthFactor: plan.progress.clamp(0.0, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: ColorManager.primaryGradient,
                            borderRadius: BorderRadius.circular(
                              AppRadius.r999.r,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── 3. Next Due Date Section (if exists) ──
              if (plan.nextDueDate.isNotEmpty) ...<Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.p12.w,
                      vertical: AppPadding.p8.h,
                    ),
                    decoration: BoxDecoration(
                      color: plan.isOverdue
                          ? ColorManager.errorContainer
                          : plan.isDueToday
                          ? ColorManager.lightSecondary
                          : ColorManager.surfaceVariant,
                      borderRadius: BorderRadius.circular(AppRadius.r10.r),
                    ),
                    child: Row(
                      children: <Widget>[
                        SvgPicture.asset(
                          IconAssets.calendar,
                          width: AppSize.s14.r,
                          height: AppSize.s14.r,
                          colorFilter: ColorFilter.mode(
                            plan.isOverdue
                                ? ColorManager.error
                                : plan.isDueToday
                                ? ColorManager.secondary
                                : ColorManager.textSecondary,
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(width: AppSize.s8.w),
                        Text(
                          '${AppStrings.nextInstallmentDueDate}: ',
                          style: getRegularStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s11,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            plan.isOverdue
                                ? '${InstallmentFormatters.formatArabicDate(plan.nextDueDate)} (${AppStrings.overdueStatus})'
                                : plan.isDueToday
                                ? '${InstallmentFormatters.formatArabicDate(plan.nextDueDate)} (${AppStrings.dueTodayStatus})'
                                : InstallmentFormatters.formatArabicDate(
                                    plan.nextDueDate,
                                  ),
                            style: getBoldStyle(
                              color: plan.isOverdue
                                  ? ColorManager.error
                                  : plan.isDueToday
                                  ? ColorManager.secondary
                                  : ColorManager.textPrimary,
                              fontSize: FontSize.s11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: AppSize.s12.h),
              ],

              // ── 4. Nested Installments List ──
              if (plan.installments.isNotEmpty) ...<Widget>[
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        AppStrings.installmentsSchedule,
                        style: getBoldStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                      SizedBox(height: AppSize.s8.h),
                      Container(
                        decoration: BoxDecoration(
                          color: ColorManager.surfaceVariant.withAlpha(120),
                          borderRadius: BorderRadius.circular(AppRadius.r12.r),
                          border: Border.all(
                            color: ColorManager.border,
                            width: AppSize.s1,
                          ),
                        ),
                        child: Column(
                          children: List<Widget>.generate(
                            plan.installments.length,
                            (int index) {
                              final DashboardInstallmentModel inst =
                                  plan.installments[index];
                              final bool isLast =
                                  index == plan.installments.length - 1;
                              return Column(
                                children: <Widget>[
                                  InstallmentRow(
                                    ordinal: InstallmentFormatters.getOrdinal(
                                      index,
                                    ),
                                    installment: inst,
                                  ),
                                  if (!isLast)
                                    Divider(
                                      color: ColorManager.border,
                                      height: AppSize.s1.h,
                                      indent: AppSize.s12.w,
                                      endIndent: AppSize.s12.w,
                                    ),
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSize.s14.h),
              ],

              // ── 5. Action Buttons ──
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppPadding.p16.w,
                  0,
                  AppPadding.p16.w,
                  AppPadding.p16.h,
                ),
                child: Row(
                  children: <Widget>[
                    // Record Payment Button
                    if (hasUnpaid) ...<Widget>[
                      Expanded(
                        child: SizedBox(
                          height: AppSize.s42.h,
                          child: ElevatedButton.icon(
                            onPressed: () => _onPayFirstUnpaid(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ColorManager.primary,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r12.r,
                                ),
                              ),
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p12.w,
                              ),
                            ),
                            icon: SvgPicture.asset(
                              IconAssets.checkCircle,
                              width: AppSize.s16.r,
                              height: AppSize.s16.r,
                              colorFilter: const ColorFilter.mode(
                                ColorManager.white,
                                BlendMode.srcIn,
                              ),
                            ),
                            label: Text(
                              AppStrings.recordPayment,
                              style: getBoldStyle(
                                color: ColorManager.white,
                                fontSize: FontSize.s13,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: AppSize.s10.w),
                    ],
                    // Call Button (No-op with TODO)
                    SizedBox(
                      height: AppSize.s42.h,
                      child: OutlinedButton.icon(
                        onPressed:
                            onCall ??
                            () {
                              // TODO: url_launcher is not installed. When added, invoke launchUrlString('tel:${plan.phoneNumber}')
                            },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: ColorManager.borderDark,
                            width: AppSize.s1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppRadius.r12.r,
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.p14.w,
                          ),
                        ),
                        icon: SvgPicture.asset(
                          IconAssets.phone,
                          width: AppSize.s16.r,
                          height: AppSize.s16.r,
                          colorFilter: const ColorFilter.mode(
                            ColorManager.textPrimary,
                            BlendMode.srcIn,
                          ),
                        ),
                        label: Text(
                          AppStrings.phoneCallAction,
                          style: getSemiBoldStyle(
                            color: ColorManager.textPrimary,
                            fontSize: FontSize.s13,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
