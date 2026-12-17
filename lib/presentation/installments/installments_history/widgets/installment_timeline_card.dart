// ─────────────────────────────────────────────────────────────
// InstallmentTimelineCard — Timeline Row Item & Card
// Mizan Design System — Responsive & Clickable to Transaction Details
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/domain/model/installments_history_model/installments_history_model.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_cubit.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_sheet.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/timeline_date_info.dart';

class InstallmentTimelineCard extends StatelessWidget {
  final InstallmentHistoryItemModel item;
  final bool isFirst;
  final bool isLast;

  const InstallmentTimelineCard({
    super.key,
    required this.item,
    this.isFirst = false,
    this.isLast = false,
  });

  void _onCardTap(BuildContext context) {
    if (item.transactionId.isNotEmpty) {
      context
          .push(Routes.transactionDetailsRoute, extra: item.transactionId)
          .then((_) {
            if (context.mounted) {
              context.read<InstallmentsHistoryCubit>().getInstallmentsHistory();
            }
          });
    }
  }

  void _onPayItem(BuildContext context) {
    showPayInstallmentSheet(
      context: context,
      installment: InstallmentbyidModel(
        id: item.installmentId,
        amount: item.amount,
        dueDate: item.dueDate,
        isPaid: item.isPaid,
        status: item.status,
        paidAt: item.paidAt,
        installmentNumber: null,
      ),
      contactName: item.contactName,
      onSuccess: () {
        if (context.mounted) {
          context.read<InstallmentsHistoryCubit>().getInstallmentsHistory();
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final InstallmentStatusStyle statusStyle =
        InstallmentStatusHelper.getHistoryItemStyle(
          isPaid: item.isPaid,
          daysOverdue: item.daysOverdue,
          status: item.status,
        );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // ── Timeline Vertical Line & Indicator Dot ──
          SizedBox(
            width: AppSize.s24.w,
            child: Stack(
              alignment: Alignment.topCenter,
              children: <Widget>[
                // Connecting line
                Positioned(
                  top: isFirst ? AppSize.s18.h : 0,
                  bottom: isLast ? null : 0,
                  height: isLast ? AppSize.s18.h : null,
                  child: Container(
                    width: AppSize.s2.w,
                    color: ColorManager.border,
                  ),
                ),

                // Dot
                Positioned(
                  top: AppSize.s14.h,
                  child: Container(
                    width: AppSize.s14.r,
                    height: AppSize.s14.r,
                    decoration: BoxDecoration(
                      color: statusStyle.dotColor,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorManager.surface,
                        width: AppSize.s2,
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: statusStyle.dotColor.withAlpha(50),
                          blurRadius: AppSize.s4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: AppSize.s8.w),

          // ── Responsive Clickable Item Card ──
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: AppMargin.m12.h),
              decoration: BoxDecoration(
                color: ColorManager.surface,
                borderRadius: BorderRadius.circular(AppRadius.r16.r),
                border: Border.all(
                  color: ColorManager.border,
                  width: AppSize.s1,
                ),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: ColorManager.shadowWarm,
                    blurRadius: AppSize.s8,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Material(
                color: ColorManager.transparent,
                child: InkWell(
                  onTap: () => _onCardTap(context),
                  borderRadius: BorderRadius.circular(AppRadius.r16.r),
                  child: Padding(
                    padding: EdgeInsets.all(AppPadding.p14.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        // ── 1. Top Row: Contact Name + Status Badge + Details Arrow ──
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            // Initials Avatar
                            Container(
                              width: AppSize.s34.r,
                              height: AppSize.s34.r,
                              decoration: const BoxDecoration(
                                color: ColorManager.lightPrimary,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  InstallmentFormatters.getInitials(
                                    item.contactName,
                                  ),
                                  style: getBoldStyle(
                                    color: ColorManager.primary,
                                    fontSize: FontSize.s12,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: AppSize.s10.w),
                            // Name & Phone
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: <Widget>[
                                  Text(
                                    item.contactName,
                                    style: getBoldStyle(
                                      color: ColorManager.textPrimary,
                                      fontSize: FontSize.s14,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (item.phoneNumber.isNotEmpty) ...<Widget>[
                                    SizedBox(height: AppSize.s1.h),
                                    Text(
                                      item.phoneNumber,
                                      style: getRegularStyle(
                                        color: ColorManager.textTertiary,
                                        fontSize: FontSize.s11,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            SizedBox(width: AppSize.s8.w),
                            // Status Badge
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p8.w,
                                vertical: AppPadding.p3.h,
                              ),
                              decoration: BoxDecoration(
                                color: statusStyle.backgroundColor,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r999.r,
                                ),
                                border: Border.all(
                                  color: statusStyle.borderColor,
                                  width: AppSize.s1,
                                ),
                              ),
                              child: Text(
                                statusStyle.label,
                                style: getBoldStyle(
                                  color: statusStyle.textColor,
                                  fontSize: FontSize.s10,
                                ),
                              ),
                            ),
                            SizedBox(width: AppSize.s6.w),
                            // Chevron indicator
                            SvgPicture.asset(
                              IconAssets.chevronLeft,
                              width: AppSize.s12.r,
                              height: AppSize.s12.r,
                              colorFilter: const ColorFilter.mode(
                                ColorManager.textTertiary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: AppSize.s10.h),
                        Divider(
                          color: ColorManager.border,
                          height: AppSize.s1.h,
                        ),
                        SizedBox(height: AppSize.s10.h),

                        // ── 2. Middle Row: Amount & Date Info ──
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            // Amount (Large & Bold)
                            Flexible(
                              flex: 4,
                              child: Text(
                                '${InstallmentFormatters.formatAmount(item.amount)} ${AppStrings.egp}',
                                style: getExtraBoldStyle(
                                  color: statusStyle.textColor,
                                  fontSize: FontSize.s16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: AppSize.s8.w),
                            // Date / Status context info
                            Flexible(
                              flex: 5,
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: TimelineDateInfo(item: item),
                              ),
                            ),
                          ],
                        ),

                        // ── 3. Bottom Action Button (for unpaid installments) ──
                        if (!item.isPaid) ...<Widget>[
                          SizedBox(height: AppSize.s12.h),
                          SizedBox(
                            height: AppSize.s38.h,
                            child: ElevatedButton.icon(
                              onPressed: () => _onPayItem(context),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorManager.primary,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    AppRadius.r10.r,
                                  ),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppPadding.p12.w,
                                ),
                              ),
                              icon: SvgPicture.asset(
                                IconAssets.checkCircle,
                                width: AppSize.s15.r,
                                height: AppSize.s15.r,
                                colorFilter: const ColorFilter.mode(
                                  ColorManager.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                              label: Text(
                                AppStrings.recordPayment,
                                style: getBoldStyle(
                                  color: ColorManager.white,
                                  fontSize: FontSize.s12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
