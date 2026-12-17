// ─────────────────────────────────────────────────────────────
// TransactionDetailsView
// Responsive Production Layout & Figma Mizan Design System Compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;

import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/get_transaction_by_id_cubit.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/get_transaction_by_id_state.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/transaction_type_style.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_sheet.dart';

class TransactionDetailsView extends StatelessWidget {
  final String transactionId;

  const TransactionDetailsView({
    super.key,
    required this.transactionId,
    required String id,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GetTransactionByIdCubit>(
      create: (_) =>
          getIt<GetTransactionByIdCubit>()..getTransactionById(transactionId),
      child: _TransactionDetailsScreen(transactionId: transactionId),
    );
  }
}

class _TransactionDetailsScreen extends StatelessWidget {
  final String transactionId;

  const _TransactionDetailsScreen({required this.transactionId});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ColorManager.background,
        body: SafeArea(
          child: BlocConsumer<GetTransactionByIdCubit, GetTransactionByIdState>(
            listenWhen:
                (GetTransactionByIdState prev, GetTransactionByIdState curr) =>
                    prev.flowState != curr.flowState ||
                    (curr.isDeleted && !prev.isDeleted),
            buildWhen:
                (GetTransactionByIdState prev, GetTransactionByIdState curr) =>
                    prev.flowState != curr.flowState || prev.data != curr.data,
            listener: (BuildContext context, GetTransactionByIdState state) {
              if (state.isDeleted) {
                FlowDialog.dismiss(context);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (context.mounted) {
                    context.popOrGo(Routes.transactionsRoute, true);
                  }
                });
                return;
              }
              FlowDialog.handle(context, state.flowState);
            },
            builder: (BuildContext context, GetTransactionByIdState state) {
              return state.flowState?.renderFullScreen(
                    context,
                    content: _buildContent(context, state.data),
                    onRetry: () => context
                        .read<GetTransactionByIdCubit>()
                        .getTransactionById(transactionId),
                  ) ??
                  _buildContent(context, state.data);
            },
          ),
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Main Content
  // ─────────────────────────────────────────────────────────────

  Widget _buildContent(BuildContext context, TransactionbyidModel? data) {
    if (data == null) {
      return const SizedBox.shrink();
    }

    return Column(
      children: <Widget>[
        _buildHeader(context, data),

        Expanded(
          child: CustomScrollView(
            scrollCacheExtent: const ScrollCacheExtent.pixels(600),
            physics: const BouncingScrollPhysics(),
            slivers: <Widget>[
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  AppPadding.p16.w,
                  AppPadding.p4.h,
                  AppPadding.p16.w,
                  0,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // Amount Card
                      _buildAmountCard(data),

                      SizedBox(height: AppSize.s12.h),

                      // Details Table
                      _buildDetailsTable(data),
                    ],
                  ),
                ),
              ),

              // Installments Tracking Section (lazy sliver list)
              if (data.isInstallment || data.installments.isNotEmpty)
                SliverPadding(
                  padding: EdgeInsets.fromLTRB(
                    AppPadding.p16.w,
                    AppPadding.p14.h,
                    AppPadding.p16.w,
                    0,
                  ),
                  sliver: _buildInstallmentTrackingSliver(context, data),
                ),

              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  AppPadding.p16.w,
                  0,
                  AppPadding.p16.w,
                  AppPadding.p24.h,
                ),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // Notes & Voice Note
                      if (data.noteText.trim().isNotEmpty ||
                          data.hasVoiceNote) ...<Widget>[
                        SizedBox(height: AppSize.s14.h),
                        _buildNotesCard(data),
                      ],

                      SizedBox(height: AppSize.s16.h),

                      // Delete Action
                      _buildActionsRow(context, data),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Header
  // ─────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context, TransactionbyidModel data) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppPadding.p16.w,
        AppPadding.p10.h,
        AppPadding.p16.w,
        AppPadding.p6.h,
      ),
      child: SizedBox(
        height: AppSize.s56.h,
        child: Row(
          children: <Widget>[
            // Back Button
            SizedBox(
              width: AppSize.s42.w,
              height: AppSize.s42.w,
              child: InkWell(
                onTap: () => context.popOrGo(Routes.transactionsRoute),
                borderRadius: BorderRadius.circular(AppRadius.r21.r),
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorManager.surface,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.border,
                      width: AppSize.s1,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: AppSize.s18.r,
                    color: ColorManager.textPrimary,
                  ),
                ),
              ),
            ),

            SizedBox(width: AppSize.s12.w),

            // Title
            Expanded(
              child: Text(
                AppStrings.txDetailsTitle,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getExtraBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s20.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Amount Card
  // ─────────────────────────────────────────────────────────────

  Widget _buildAmountCard(TransactionbyidModel data) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p18.w,
        vertical: AppPadding.p16.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withAlpha(5),
            blurRadius: AppSize.s10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          // Amount & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  _getAmountSubtitle(data),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: getMediumStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s12.sp,
                  ),
                ),
                SizedBox(height: AppSize.s4.h),
                Text(
                  "${_formatAmount(data.amount)} ${AppStrings.egp}",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s24.sp,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(width: AppSize.s12.w),

          // Type badge
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p8.h,
            ),
            decoration: BoxDecoration(
              color: data.type.typeStyle.background,
              borderRadius: BorderRadius.circular(AppRadius.r100.r),
            ),
            child: Text(
              _getBadgeText(data.type),
              textAlign: TextAlign.center,
              style: getBoldStyle(
                color: data.type.typeStyle.text,
                fontSize: FontSize.s12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Details Table
  // ─────────────────────────────────────────────────────────────

  Widget _buildDetailsTable(TransactionbyidModel data) {
    final String partyLabel = _getPartyLabel(data.type);
    final String partyValue = data.effectivePartyName;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p4.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withAlpha(5),
            blurRadius: AppSize.s10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          _buildMetaRow(
            label: partyLabel,
            value: partyValue,
            valueColor: ColorManager.primary,
          ),
          _buildMetaRow(
            label: AppStrings.txDetailsTypeLabel,
            value: _getTransactionTypeLabel(data.type),
          ),
          _buildMetaRow(
            label: AppStrings.txDetailsDateLabel,
            value: _formatDateTime(
              data.transactionDate.isNotEmpty
                  ? data.transactionDate
                  : data.createdAt,
            ),
          ),
          _buildMetaRow(
            label: AppStrings.txDetailsPaymentMethodLabel,
            value: _getPaymentMethodLabel(data.paymentMethod),
          ),
          _buildMetaRow(
            label: AppStrings.txDetailsPaymentPlan,
            value: data.isInstallment
                ? AppStrings.transactionByIdViewText1(
                    _getInstallmentPlanModeLabel(data.installmentPlanMode),
                    data.installments.length,
                  )
                : AppStrings.txDetailsFullPayment,
            isLast: true,
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Meta Row
  // ─────────────────────────────────────────────────────────────

  Widget _buildMetaRow({
    required String label,
    required String value,
    Color valueColor = ColorManager.textPrimary,
    bool isLast = false,
  }) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: AppPadding.p12.h),
      decoration: isLast
          ? null
          : BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: ColorManager.border.withAlpha(150),
                  width: AppSize.s1,
                ),
              ),
            ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(
            flex: 4,
            child: Text(
              label,
              textAlign: TextAlign.right,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: getSemiBoldStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s13.sp,
              ),
            ),
          ),
          SizedBox(width: AppSize.s14.w),
          Expanded(
            flex: 6,
            child: Text(
              value,
              textAlign: TextAlign.left,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: getSemiBoldStyle(
                color: valueColor,
                fontSize: FontSize.s13.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Installments Section
  // ─────────────────────────────────────────────────────────────

  Widget _buildInstallmentTrackingSliver(
    BuildContext context,
    TransactionbyidModel data,
  ) {
    final num totalPaid = data.totalPaid;
    final num totalRemaining = data.totalRemaining;
    final double progressRatio = data.progressRatio;
    final List<InstallmentbyidModel> installments = data.installments;

    return DecoratedSliver(
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withAlpha(5),
            blurRadius: AppSize.s10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      sliver: SliverPadding(
        padding: EdgeInsets.all(AppPadding.p16.w),
        sliver: SliverMainAxisGroup(
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  // Section Title
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          AppStrings.txDetailsInstallmentsTitle,
                          textAlign: TextAlign.right,
                          style: getBoldStyle(
                            color: ColorManager.textPrimary,
                            fontSize: FontSize.s16.sp,
                          ),
                        ),
                      ),
                      SizedBox(width: AppSize.s10.w),
                      Container(
                        width: AppSize.s32.r,
                        height: AppSize.s32.r,
                        decoration: const BoxDecoration(
                          color: ColorManager.lightPrimary,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Icon(
                          Icons.receipt_long_rounded,
                          size: AppSize.s18.r,
                          color: ColorManager.primary,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: AppSize.s14.h),

                  // Summary & Progress Bar
                  _buildInstallmentsSummary(
                    totalPaid: totalPaid,
                    totalRemaining: totalRemaining,
                    progressRatio: progressRatio,
                  ),

                  SizedBox(height: AppSize.s14.h),
                ],
              ),
            ),

            // List of Installment Cards (lazy sliver list)
            if (installments.isEmpty)
              SliverToBoxAdapter(child: _buildEmptyInstallments())
            else
              SliverList.separated(
                itemCount: installments.length,
                separatorBuilder: (_, _) => SizedBox(height: AppSize.s10.h),
                itemBuilder: (BuildContext ctx, int index) {
                  final InstallmentbyidModel item = installments[index];
                  return KeyedSubtree(
                    key: ValueKey<String>(item.id),
                    child: _buildInstallmentItem(context, item, index, data),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Installments Summary
  // ─────────────────────────────────────────────────────────────

  Widget _buildInstallmentsSummary({
    required num totalPaid,
    required num totalRemaining,
    required double progressRatio,
  }) {
    final int percent = (progressRatio * 100).toInt();

    return Container(
      padding: EdgeInsets.all(AppPadding.p12.w),
      decoration: BoxDecoration(
        color: ColorManager.background,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: _buildSummaryValue(
                  label: AppStrings.txDetailsRemaining,
                  value: totalRemaining,
                  valueColor: ColorManager.error,
                  alignment: CrossAxisAlignment.start,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p8.w,
                  vertical: AppPadding.p4.h,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.lightPrimary,
                  borderRadius: BorderRadius.circular(AppRadius.r100.r),
                ),
                child: Text(
                  '$percent%',
                  style: getBoldStyle(
                    color: ColorManager.primary,
                    fontSize: FontSize.s11.sp,
                  ),
                ),
              ),
              Expanded(
                child: _buildSummaryValue(
                  label: AppStrings.txDetailsPaid,
                  value: totalPaid,
                  valueColor: ColorManager.success,
                  alignment: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),

          SizedBox(height: AppSize.s10.h),

          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.r999.r),
            child: LinearProgressIndicator(
              value: progressRatio,
              minHeight: AppSize.s7.h,
              backgroundColor: ColorManager.border,
              valueColor: const AlwaysStoppedAnimation<Color>(
                ColorManager.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryValue({
    required String label,
    required num value,
    Color? valueColor,
    required CrossAxisAlignment alignment,
  }) {
    return Column(
      crossAxisAlignment: alignment,
      children: <Widget>[
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: getMediumStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s11.sp,
          ),
        ),
        SizedBox(height: AppSize.s2.h),
        Text(
          "${_formatAmount(value)} ${AppStrings.egp}",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: alignment == CrossAxisAlignment.end
              ? TextAlign.right
              : TextAlign.left,
          style: getBoldStyle(
            color: valueColor ?? ColorManager.textPrimary,
            fontSize: FontSize.s13.sp,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Installment Item
  // ─────────────────────────────────────────────────────────────

  Widget _buildInstallmentItem(
    BuildContext context,
    InstallmentbyidModel inst,
    int index,
    TransactionbyidModel txData,
  ) {
    final int installmentNumber = inst.installmentNumber ?? (index + 1);
    final String statusStr = inst.status.toLowerCase();
    final bool isPaid =
        inst.isPaid ||
        statusStr == 'paid' ||
        statusStr == AppStrings.txDetailsStatusPaid;

    final String partyName = txData.effectivePartyName;

    return GestureDetector(
      onTap: isPaid
          ? null
          : () => showPayInstallmentSheet(
              context: context,
              installment: inst,
              contactName: partyName,
              transactionType: txData.type,
              totalInstallments: txData.installments.length,
              onSuccess: () {
                // Reload transaction to update full UI
                context.read<GetTransactionByIdCubit>().getTransactionById(
                  transactionId,
                );
              },
            ),
      child: AnimatedContainer(
        duration: AppDuration.d200,
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p14.w,
          vertical: AppPadding.p12.h,
        ),
        decoration: BoxDecoration(
          color: isPaid ? ColorManager.background : ColorManager.surface,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          border: Border.all(
            color: isPaid
                ? ColorManager.border
                : ColorManager.primary.withAlpha(60),
            width: isPaid ? 1 : 1.2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // First Row: Header + Status
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Expanded(
                  child: Text(
                    'قسط $installmentNumber',
                    textAlign: TextAlign.right,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getBoldStyle(
                      color: ColorManager.textPrimary,
                      fontSize: FontSize.s14.sp,
                    ),
                  ),
                ),
                SizedBox(width: AppSize.s8.w),
                _buildInstallmentStatusBadge(inst),
                if (!isPaid) ...<Widget>[
                  SizedBox(width: AppSize.s6.w),
                  Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: AppSize.s13.r,
                    color: ColorManager.primary,
                  ),
                ],
              ],
            ),

            SizedBox(height: AppSize.s10.h),

            // Divider
            Container(
              height: AppSize.s1,
              color: ColorManager.border.withAlpha(120),
            ),

            SizedBox(height: AppSize.s10.h),

            // Details Row: Due Date & Amount
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: _buildInstallmentInfo(
                    icon: Icons.calendar_today_outlined,
                    label: AppStrings.txDetailsInstallmentDueDate,
                    value: _formatDate(inst.dueDate),
                    textAlign: TextAlign.right,
                  ),
                ),
                SizedBox(width: AppSize.s12.w),
                Expanded(
                  child: _buildInstallmentInfo(
                    icon: Icons.payments_outlined,
                    label: AppStrings.transactionByIdViewText2,
                    value: '${_formatAmount(inst.amount)} ${AppStrings.egp}',
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            ),

            // Paid Date if paid
            if (isPaid && inst.paidAt.isNotEmpty) ...<Widget>[
              SizedBox(height: AppSize.s8.h),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p10.w,
                  vertical: AppPadding.p6.h,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.successContainer,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      Icons.check_circle_rounded,
                      size: AppSize.s14.r,
                      color: ColorManager.success,
                    ),
                    SizedBox(width: AppSize.s6.w),
                    Expanded(
                      child: Text(
                        AppStrings.transactionByIdViewText3(
                          _formatDateTime(inst.paidAt),
                        ),
                        style: getSemiBoldStyle(
                          color: ColorManager.success,
                          fontSize: FontSize.s11.sp,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Action hint for unpaid
            if (!isPaid) ...<Widget>[
              SizedBox(height: AppSize.s10.h),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.p10.w,
                  vertical: AppPadding.p6.h,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.lightPrimary,
                  borderRadius: BorderRadius.circular(AppRadius.r8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.touch_app_outlined,
                      size: AppSize.s14.r,
                      color: ColorManager.primary,
                    ),
                    SizedBox(width: AppSize.s6.w),
                    Text(
                      AppStrings.transactionByIdViewText4,
                      style: getBoldStyle(
                        color: ColorManager.primary,
                        fontSize: FontSize.s11.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Installment Info Column
  // ─────────────────────────────────────────────────────────────

  Widget _buildInstallmentInfo({
    required IconData icon,
    required String label,
    required String value,
    required TextAlign textAlign,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(icon, size: AppSize.s14.r, color: ColorManager.textSecondary),
            SizedBox(width: AppSize.s4.w),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getMediumStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s11.sp,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: AppSize.s3.h),
        Text(
          value,
          textAlign: textAlign,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s12.sp,
          ),
        ),
      ],
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Installment Status Badge
  // ─────────────────────────────────────────────────────────────

  Widget _buildInstallmentStatusBadge(InstallmentbyidModel inst) {
    final String statusStr = inst.status.toLowerCase();
    final bool isPaid =
        inst.isPaid ||
        statusStr == "paid" ||
        statusStr == AppStrings.txDetailsStatusPaid;

    bool isOverdue =
        statusStr == "overdue" || statusStr == AppStrings.txDetailsOverdue;

    if (!isPaid && !isOverdue && inst.dueDate.isNotEmpty) {
      try {
        final DateTime due = parseBusinessDate(inst.dueDate);
        if (due.isBefore(DateTime.now())) {
          isOverdue = true;
        }
      } catch (_) {}
    }

    final Color bgColor;
    final Color textColor;
    final String label;

    if (isPaid) {
      bgColor = ColorManager.successContainer;
      textColor = ColorManager.success;
      label = AppStrings.txDetailsStatusPaid;
    } else if (isOverdue) {
      bgColor = ColorManager.errorContainer;
      textColor = ColorManager.error;
      label = AppStrings.txDetailsOverdue;
    } else {
      bgColor = ColorManager.lightPrimary;
      textColor = ColorManager.primary;
      label = AppStrings.txDetailsUpcoming;
    }

    return Container(
      constraints: BoxConstraints(minWidth: AppSize.s52.w),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p10.w,
        vertical: AppPadding.p4.h,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadius.r100.r),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: getBoldStyle(color: textColor, fontSize: FontSize.s10.sp),
      ),
    );
  }

  Widget _buildEmptyInstallments() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: AppPadding.p16.h),
      alignment: Alignment.center,
      child: Text(
        AppStrings.transactionByIdViewText5,
        style: getMediumStyle(
          color: ColorManager.textSecondary,
          fontSize: FontSize.s12.sp,
        ),
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Notes Card
  // ─────────────────────────────────────────────────────────────

  Widget _buildNotesCard(TransactionbyidModel data) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.p16.w),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withAlpha(5),
            blurRadius: AppSize.s10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                Icons.sticky_note_2_outlined,
                size: AppSize.s18.r,
                color: ColorManager.primary,
              ),
              SizedBox(width: AppSize.s8.w),
              Text(
                AppStrings.txDetailsNotes,
                textAlign: TextAlign.right,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s14.sp,
                ),
              ),
            ],
          ),

          if (data.noteText.trim().isNotEmpty) ...<Widget>[
            SizedBox(height: AppSize.s8.h),
            Text(
              data.noteText,
              textAlign: TextAlign.right,
              style: getMediumStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s13.sp,
                height: AppSize.s1_4,
              ),
            ),
          ],

          if (data.hasVoiceNote) ...<Widget>[
            SizedBox(height: AppSize.s10.h),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.p12.w,
                vertical: AppPadding.p8.h,
              ),
              decoration: BoxDecoration(
                color: ColorManager.lightPrimary,
                borderRadius: BorderRadius.circular(AppRadius.r10.r),
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.mic_rounded,
                    size: AppSize.s18.r,
                    color: ColorManager.primary,
                  ),
                  SizedBox(width: AppSize.s8.w),
                  Text(
                    AppStrings.transactionByIdViewText6,
                    style: getSemiBoldStyle(
                      color: ColorManager.primary,
                      fontSize: FontSize.s12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Actions
  // ─────────────────────────────────────────────────────────────

  Widget _buildActionsRow(BuildContext context, TransactionbyidModel data) {
    return SizedBox(
      width: double.infinity,
      height: AppSize.s48.h,
      child: InkWell(
        onTap: () => _showDeleteConfirmDialog(context, data),
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        child: Container(
          decoration: BoxDecoration(
            color: ColorManager.errorContainer,
            borderRadius: BorderRadius.circular(AppRadius.r14.r),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                Icons.delete_outline_rounded,
                size: AppSize.s18.r,
                color: ColorManager.error,
              ),
              SizedBox(width: AppSize.s8.w),
              Text(
                AppStrings.txDetailsDelete,
                style: getSemiBoldStyle(
                  color: ColorManager.error,
                  fontSize: FontSize.s14.sp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmDialog(
    BuildContext context,
    TransactionbyidModel data,
  ) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: ColorManager.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
            ),
            title: Row(
              children: <Widget>[
                Container(
                  padding: EdgeInsets.all(AppPadding.p8.r),
                  decoration: const BoxDecoration(
                    color: ColorManager.errorContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_outline_rounded,
                    color: ColorManager.error,
                    size: AppSize.s20,
                  ),
                ),
                SizedBox(width: AppSize.s10.w),
                Text(
                  AppStrings.txDetailsDelete,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16.sp,
                  ),
                ),
              ],
            ),
            content: Text(
              AppStrings.transactionByIdViewText7,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s13.sp,
                height: AppSize.s1_5,
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: ColorManager.textSecondary,
                        side: const BorderSide(color: ColorManager.border),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r12.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.p12.h,
                        ),
                      ),
                      child: Text(
                        AppStrings.cancel,
                        style: getSemiBoldStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s14.sp,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSize.s14.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                        context
                            .read<GetTransactionByIdCubit>()
                            .deleteTransaction();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.error,
                        foregroundColor: ColorManager.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r12.r),
                        ),
                        padding: EdgeInsets.symmetric(
                          vertical: AppPadding.p12.h,
                        ),
                      ),
                      child: Text(
                        AppStrings.delete,
                        style: getBoldStyle(
                          color: ColorManager.white,
                          fontSize: FontSize.s14.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Badge Helpers
  // ─────────────────────────────────────────────────────────────

  String _getBadgeText(String? type) {
    if (type == null || type.isEmpty) {
      return AppStrings.transactionByIdViewText8;
    }
    final String lower = type.toLowerCase();
    if (lower == "sale" || lower == AppStrings.quickSale) {
      return AppStrings.transactionByIdViewText9;
    }
    if (lower == "purchase" || lower == AppStrings.quickPurchase) {
      return AppStrings.purchaseSupplier;
    }
    if (lower == "collect" || lower == AppStrings.quickCollect) {
      return AppStrings.quickCollect;
    }
    if (lower == "pay" || lower == AppStrings.quickPay) {
      return AppStrings.quickPay;
    }
    return type;
  }

  String _getAmountSubtitle(TransactionbyidModel data) {
    final String lower = data.type.toLowerCase();
    if (lower == "sale" || lower == AppStrings.quickSale) {
      return AppStrings.transactionByIdViewText10;
    }
    if (lower == "purchase" || lower == AppStrings.quickPurchase) {
      return AppStrings.transactionByIdViewText11;
    }
    if (lower == "collect" || lower == AppStrings.quickCollect) {
      return AppStrings.transactionByIdViewText12;
    }
    if (lower == "pay" || lower == AppStrings.quickPay) {
      return AppStrings.transactionByIdViewText13;
    }
    return AppStrings.transactionByIdViewText14;
  }

  String _getPartyLabel(String? type) {
    final String lower = type?.toLowerCase() ?? "";
    if (lower == "purchase" || lower == AppStrings.quickPurchase) {
      return AppStrings.transactionByIdViewText15;
    }
    return AppStrings.transactionByIdViewText16;
  }

  String _getTransactionTypeLabel(String? type) {
    if (type == null || type.isEmpty) return "—";
    final String lower = type.toLowerCase();
    if (lower == "sale") return AppStrings.quickSale;
    if (lower == "purchase") return AppStrings.quickPurchase;
    if (lower == "collect") return AppStrings.quickCollect;
    if (lower == "pay") return AppStrings.quickPay;
    return type;
  }

  String _getPaymentMethodLabel(String? method) {
    if (method == null || method.isEmpty) return "—";
    final String lower = method.toLowerCase();
    if (lower == "cash") return AppStrings.transactionByIdViewText17;
    if (lower == "bank") return AppStrings.transactionByIdViewText18;
    if (lower == "wallet") return AppStrings.transactionByIdViewText19;
    if (lower == "card") return AppStrings.transactionByIdViewText20;
    return method;
  }

  String _getInstallmentPlanModeLabel(String? mode) {
    if (mode == null || mode.isEmpty) return AppStrings.installmentsCountSuffix;
    final String lower = mode.toLowerCase();
    if (lower == "automatic") return AppStrings.txDetailsAutomaticInstallment;
    if (lower == "custom") return AppStrings.txDetailsCustomInstallment;
    return mode;
  }

  String _formatAmount(num? value) {
    if (value == null) return '0.00';
    final intl.NumberFormat formatter = intl.NumberFormat('#,##0.##', 'en');
    return formatter.format(value);
  }

  static const List<String> _arabicMonths = <String>[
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

  DateTime _parseToLocal(String raw) => parseServerTime(raw);

  String _formatDate(String? raw) {
    if (raw == null || raw.isEmpty) return "—";
    try {
      final DateTime dt = parseBusinessDate(raw);
      final String month = _arabicMonths[(dt.month - 1).clamp(0, 11)];
      return '${dt.day} $month ${dt.year}';
    } catch (_) {
      return raw;
    }
  }

  String _formatDateTime(String? raw) {
    if (raw == null || raw.isEmpty) return "—";
    try {
      final DateTime dt = _parseToLocal(raw);
      final String month = _arabicMonths[(dt.month - 1).clamp(0, 11)];
      final int hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
      final String minute = dt.minute.toString().padLeft(2, '0');
      final String period = dt.hour >= 12
          ? AppStrings.transactionItemTileText7
          : AppStrings.transactionItemTileText8;
      return '${dt.day} $month ${dt.year} - $hour:$minute $period';
    } catch (_) {
      return raw;
    }
  }
}
