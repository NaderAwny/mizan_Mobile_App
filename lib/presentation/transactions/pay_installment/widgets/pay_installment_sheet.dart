import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_cubit.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class PayInstallmentSheet extends StatefulWidget {
  final InstallmentbyidModel installment;
  final String contactName;
  final String? transactionType;
  final int? totalInstallments;
  final VoidCallback onSuccess;

  const PayInstallmentSheet({
    super.key,
    required this.installment,
    required this.contactName,
    this.transactionType,
    this.totalInstallments,
    required this.onSuccess,
  });

  @override
  State<PayInstallmentSheet> createState() => _PayInstallmentSheetState();
}

class _PayInstallmentSheetState extends State<PayInstallmentSheet> {
  // ─────────────────────────────────────────────────────────────
  // Helpers
  // ─────────────────────────────────────────────────────────────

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

  String _formatDateTime(DateTime dt) {
    final String month = _arabicMonths[(dt.month - 1).clamp(0, 11)];
    final int hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final String minute = dt.minute.toString().padLeft(2, '0');
    final String period = dt.hour >= 12
        ? AppStrings.transactionItemTileText7
        : AppStrings.transactionItemTileText8;
    return '${dt.day} $month ${dt.year} - $hour:$minute $period';
  }

  String _formatDueDate(String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    try {
      final DateTime dt = parseBusinessDate(raw);
      final String month = _arabicMonths[(dt.month - 1).clamp(0, 11)];
      return '${dt.day} $month ${dt.year}';
    } catch (_) {
      return raw;
    }
  }

  /// حساب عدد أيام التأخير أو الأيام المتبقية
  int _overdueDays() {
    if (widget.installment.dueDate.isEmpty) {
      return 0;
    }
    try {
      final DateTime due = parseBusinessDate(widget.installment.dueDate);
      final DateTime now = DateTime.now();
      final int diff = DateTime(
        now.year,
        now.month,
        now.day,
      ).difference(DateTime(due.year, due.month, due.day)).inDays;
      return diff;
    } catch (_) {
      return 0;
    }
  }

  String _overdueLabel() {
    final int days = _overdueDays();
    if (days < 0) {
      final int remaining = -days;
      return 'مستحق خلال $remaining ${remaining == 1 ? AppStrings.dayUnit : 'أيام'}';
    } else if (days == 0) {
      return AppStrings.dueTodayStatus;
    } else {
      return 'متأخر $days ${days == 1 ? AppStrings.dayUnit : 'أيام'}';
    }
  }

  Color _overdueColor() {
    final int days = _overdueDays();
    if (days <= 0) return ColorManager.primary;
    return ColorManager.error;
  }

  Color _overdueContainerColor() {
    final int days = _overdueDays();
    if (days <= 0) return ColorManager.lightPrimary;
    return ColorManager.errorContainer;
  }

  String _getPartyLabel() {
    final String t = widget.transactionType?.toLowerCase() ?? '';
    if (t == 'purchase' || t == AppStrings.quickPurchase) {
      return AppStrings.payInstallmentSheetText1;
    }
    return AppStrings.payInstallmentSheetText2;
  }

  /// تأكيد السداد — إذا كان القسط مستقبلياً يظهر تنبيه للمستخدم
  void _handleConfirmPayment(BuildContext context) {
    final int days = _overdueDays();
    if (days < 0) {
      final int daysRemaining = -days;
      showDialog<void>(
        context: context,
        builder: (BuildContext dialogCtx) => Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: ColorManager.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
            ),
            icon: Icon(
              Icons.info_outline_rounded,
              color: ColorManager.primary,
              size: AppSize.s38.r,
            ),
            title: Text(
              AppStrings.payInstallmentSheetText3,
              textAlign: TextAlign.center,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
            ),
            content: Text(
              AppStrings.payInstallmentSheetText21(
                daysRemaining,
                daysRemaining == 1
                    ? AppStrings.dayUnit
                    : AppStrings.payInstallmentSheetText4,
                _formatDueDate(widget.installment.dueDate),
              ),
              textAlign: TextAlign.center,
              style: getMediumStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s13,
                height: AppSize.s1_5,
              ),
            ),
            actionsAlignment: MainAxisAlignment.center,
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(dialogCtx).pop(),
                child: Text(
                  AppStrings.payInstallmentSheetText5,
                  style: getMediumStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p18.w,
                    vertical: AppPadding.p8.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r10.r),
                  ),
                ),
                onPressed: () {
                  Navigator.of(dialogCtx).pop();
                  HapticFeedback.mediumImpact();
                  context.read<PayInstallmentCubit>().pay(
                    widget.installment.id,
                  );
                },
                child: Text(
                  AppStrings.payInstallmentSheetText6,
                  style: getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else {
      HapticFeedback.mediumImpact();
      context.read<PayInstallmentCubit>().pay(widget.installment.id);
    }
  }

  // ─────────────────────────────────────────────────────────────
  // Build
  // ─────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PayInstallmentCubit, PayInstallmentState>(
      listenWhen: (PayInstallmentState prev, PayInstallmentState curr) =>
          (curr.flowState is ErrorState && prev.flowState != curr.flowState) ||
          (curr.isSuccess && !prev.isSuccess),
      buildWhen: (PayInstallmentState prev, PayInstallmentState curr) =>
          (prev.flowState is LoadingState) != (curr.flowState is LoadingState),
      listener: (BuildContext ctx, PayInstallmentState state) {
        FlowDialog.handle(ctx, state.flowState, showLoading: false);
        if (state.isSuccess) {
          Navigator.of(ctx).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: <Widget>[
                  const Icon(
                    Icons.check_circle_rounded,
                    color: ColorManager.white,
                  ),
                  SizedBox(width: AppSize.s8.w),
                  const Text(AppStrings.payInstallmentSheetText7),
                ],
              ),
              backgroundColor: ColorManager.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r10.r),
              ),
              duration: AppDuration.d3000,
            ),
          );
          widget.onSuccess();
        }
      },
      builder: (BuildContext ctx, PayInstallmentState state) {
        final bool isLoading = state.flowState is LoadingState;

        return Directionality(
          textDirection: TextDirection.rtl,
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.surface,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppRadius.r28.r),
              ),
            ),
            padding: EdgeInsets.fromLTRB(
              AppPadding.p20.w,
              0,
              AppPadding.p20.w,
              MediaQuery.of(context).viewInsets.bottom + AppPadding.p24.h,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // ── Drag Handle ──
                Center(
                  child: Container(
                    margin: EdgeInsets.only(
                      top: AppMargin.m12.h,
                      bottom: AppMargin.m18.h,
                    ),
                    width: AppSize.s44.w,
                    height: AppSize.s4.h,
                    decoration: BoxDecoration(
                      color: ColorManager.border,
                      borderRadius: BorderRadius.circular(AppRadius.r999.r),
                    ),
                  ),
                ),

                // ── Header Icon ──
                Center(
                  child: Container(
                    width: AppSize.s62.r,
                    height: AppSize.s62.r,
                    decoration: BoxDecoration(
                      color: ColorManager.lightPrimary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ColorManager.primary.withAlpha(45),
                        width: AppSize.s1_5,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.check_circle_outline_rounded,
                        size: AppSize.s32.r,
                        color: ColorManager.primary,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: AppSize.s10.h),

                // ── Title ──
                Text(
                  AppStrings.payInstallmentSheetText8,
                  textAlign: TextAlign.center,
                  style: getExtraBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s20,
                  ),
                ),

                SizedBox(height: AppSize.s6.h),

                Text(
                  AppStrings.payInstallmentSheetText9,
                  textAlign: TextAlign.center,
                  style: getMediumStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s13,
                    height: AppSize.s1_4,
                  ),
                ),

                SizedBox(height: AppSize.s10.h),

                // ── Details Card ──
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p16.w,
                    vertical: AppPadding.p14.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.background,
                    borderRadius: BorderRadius.circular(AppRadius.r16.r),
                    border: Border.all(
                      color: ColorManager.border,
                      width: AppSize.s1,
                    ),
                  ),
                  child: Column(
                    children: <Widget>[
                      // الطرف (العميل / المورد)
                      _buildDetailRow(
                        label: _getPartyLabel(),
                        value: widget.contactName,
                        valueColor: ColorManager.primary,
                      ),

                      _buildDivider(),

                      // رقم الدفعة
                      _buildDetailRow(
                        label: AppStrings.payInstallmentSheetText10,
                        valueWidget: Wrap(
                          alignment: WrapAlignment.end,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: AppSize.s8.w,
                          runSpacing: AppSize.s4.h,
                          children: <Widget>[
                            // حالة الاستحقاق
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p8.w,
                                vertical: AppPadding.p3.h,
                              ),
                              decoration: BoxDecoration(
                                color: _overdueContainerColor(),
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r100.r,
                                ),
                              ),
                              child: Text(
                                _overdueLabel(),
                                style: getBoldStyle(
                                  color: _overdueColor(),
                                  fontSize: FontSize.s10,
                                ),
                              ),
                            ),
                            Text(
                              widget.installment.installmentNumber != null
                                  ? (widget.totalInstallments != null &&
                                            widget.totalInstallments! > 0
                                        ? AppStrings.payInstallmentSheetText11(
                                            widget
                                                .installment
                                                .installmentNumber,
                                            widget.totalInstallments,
                                          )
                                        : AppStrings.payInstallmentSheetText12(
                                            widget
                                                .installment
                                                .installmentNumber,
                                          ))
                                  : (widget.totalInstallments != null &&
                                            widget.totalInstallments! > 0
                                        ? AppStrings.payInstallmentSheetText13(
                                            widget.totalInstallments,
                                          )
                                        : AppStrings.payInstallmentSheetText14),
                              style: getSemiBoldStyle(
                                color: ColorManager.textPrimary,
                                fontSize: FontSize.s13,
                              ),
                            ),
                          ],
                        ),
                      ),

                      _buildDivider(),

                      // مبلغ القسط
                      _buildDetailRow(
                        label: AppStrings.payInstallmentSheetText15,
                        value: AppStrings.payInstallmentSheetText16(
                          _formatAmount(widget.installment.amount),
                        ),
                        valueStyle: getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s16,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSize.s14.h),

                // ── تاريخ ووقت السداد الفعلي (تلقائي) ──
                Text(
                  AppStrings.payInstallmentSheetText17,
                  style: getSemiBoldStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s13,
                  ),
                ),

                SizedBox(height: AppSize.s8.h),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p14.w,
                    vertical: AppPadding.p13.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.background,
                    borderRadius: BorderRadius.circular(AppRadius.r14.r),
                    border: Border.all(
                      color: ColorManager.border,
                      width: AppSize.s1,
                    ),
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(
                        Icons.access_time_filled_rounded,
                        size: AppSize.s18.r,
                        color: ColorManager.primary,
                      ),
                      SizedBox(width: AppSize.s10.w),
                      Expanded(
                        child: Text(
                          _formatDateTime(DateTime.now()),
                          style: getSemiBoldStyle(
                            color: ColorManager.textPrimary,
                            fontSize: FontSize.s13,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppPadding.p8.w,
                          vertical: AppPadding.p3.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorManager.lightPrimary,
                          borderRadius: BorderRadius.circular(AppRadius.r8.r),
                        ),
                        child: Text(
                          AppStrings.payInstallmentSheetText18,
                          style: getBoldStyle(
                            color: ColorManager.primary,
                            fontSize: FontSize.s10,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: AppSize.s10.h),

                // ── CTA — تأكيد السداد ──
                SizedBox(
                  height: AppSize.s68.h,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: isLoading ? null : ColorManager.primaryGradient,
                      color: isLoading ? ColorManager.surfaceVariant : null,
                      borderRadius: BorderRadius.circular(AppRadius.r14.r),
                      boxShadow: isLoading
                          ? null
                          : const <BoxShadow>[AppShadows.fabShadow],
                    ),
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () => _handleConfirmPayment(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.transparent,
                        shadowColor: ColorManager.transparent,
                        disabledBackgroundColor: ColorManager.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r14.r),
                        ),
                      ),
                      child: isLoading
                          ? SizedBox(
                              width: AppSize.s22.r,
                              height: AppSize.s22.r,
                              child: const CircularProgressIndicator(
                                strokeWidth: AppSize.s2_5,
                                color: ColorManager.white,
                              ),
                            )
                          : Text(
                              AppStrings.payInstallmentSheetText19,
                              style: getBoldStyle(
                                color: ColorManager.white,
                                fontSize: FontSize.s16,
                              ),
                            ),
                    ),
                  ),
                ),

                SizedBox(height: AppSize.s8.h),

                // ── إلغاء ──
                TextButton(
                  onPressed: isLoading
                      ? null
                      : () => Navigator.of(context).pop(),
                  child: Text(
                    AppStrings.payInstallmentSheetText20,
                    style: getMediumStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ─────────────────────────────────────────────────────────────
  // Helper Widgets
  // ─────────────────────────────────────────────────────────────

  Widget _buildDetailRow({
    required String label,
    String? value,
    Widget? valueWidget,
    Color? valueColor,
    TextStyle? valueStyle,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppPadding.p8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(
            flex: 3,
            child: Text(
              label,
              textAlign: TextAlign.right,
              style: getSemiBoldStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s12,
              ),
            ),
          ),
          SizedBox(width: AppSize.s8.w),
          Expanded(
            flex: 7,
            child: Align(
              alignment: Alignment.centerLeft,
              child:
                  valueWidget ??
                  Text(
                    value ?? '—',
                    textAlign: TextAlign.left,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style:
                        valueStyle ??
                        getSemiBoldStyle(
                          color: valueColor ?? ColorManager.textPrimary,
                          fontSize: FontSize.s13,
                        ),
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: AppSize.s1,
      color: ColorManager.border.withAlpha(150),
    );
  }
}
