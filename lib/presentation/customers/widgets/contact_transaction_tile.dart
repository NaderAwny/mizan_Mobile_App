import 'package:flutter/material.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// Transaction Tile in Contact Details (Figma Node #3:1234)
class ContactTransactionTile extends StatelessWidget {
  final ContactTransaction transaction;
  final VoidCallback? onTap;

  const ContactTransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
  });

  bool get _isSale =>
      transaction.type.toLowerCase() == 'sale' ||
      transaction.type == AppStrings.quickSale ||
      transaction.type.toLowerCase() == 'income';

  String _formatDate(String isoDate) {
    if (isoDate.isEmpty) return "—";
    try {
      final DateTime date = parseServerTime(isoDate);
      return "${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return isoDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isSale = _isSale;
    final String amountPrefix = isSale ? "+" : "-";
    final Color amountColor = isSale
        ? ColorManager.success
        : ColorManager.error;

    return Container(
      margin: EdgeInsets.only(bottom: AppMargin.m10.h),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.shadowWarm,
            offset: Offset(0, 2),
            blurRadius: AppSize.s6,
          ),
        ],
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.r16.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p12.h,
            ),
            child: Row(
              children: <Widget>[
                // Left Column: Amount & Badges
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      "$amountPrefix${transaction.amount} ${AppConstants.defaultCurrency}",
                      textDirection: TextDirection.ltr,
                      style: getBoldStyle(
                        color: amountColor,
                        fontSize: FontSize.s14,
                      ),
                    ),
                    SizedBox(height: AppSize.s6.h),
                    Row(
                      children: <Widget>[
                        // Payment Method Badge
                        if (transaction.paymentMethod.isNotEmpty)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppPadding.p6.w,
                              vertical: AppPadding.p2.h,
                            ),
                            margin: EdgeInsets.only(left: AppMargin.m4.w),
                            decoration: BoxDecoration(
                              color: ColorManager.surfaceVariant,
                              borderRadius: BorderRadius.circular(
                                AppRadius.r6.r,
                              ),
                            ),
                            child: Text(
                              transaction.paymentMethod == "Cash"
                                  ? AppStrings.cash
                                  : transaction.paymentMethod,
                              style: getMediumStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s10,
                              ),
                            ),
                          ),

                        // Type Badge
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.p6.w,
                            vertical: AppPadding.p2.h,
                          ),
                          decoration: BoxDecoration(
                            color: isSale
                                ? ColorManager.successContainer
                                : ColorManager.errorContainer,
                            borderRadius: BorderRadius.circular(AppRadius.r6.r),
                          ),
                          child: Text(
                            isSale
                                ? AppStrings.clientCollection
                                : AppStrings.purchaseSupplier,
                            style: getBoldStyle(
                              color: isSale
                                  ? ColorManager.success
                                  : ColorManager.error,
                              fontSize: FontSize.s10,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const Spacer(),

                // Right Column: Title & Date
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      Text(
                        transaction.partyName.isNotEmpty
                            ? transaction.partyName
                            : (isSale
                                  ? AppStrings.accountPayment
                                  : AppStrings.purchaseSupplier),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.right,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      SizedBox(height: AppSize.s4.h),
                      Text(
                        _formatDate(transaction.transactionDate),
                        style: getRegularStyle(
                          color: ColorManager.textTertiary,
                          fontSize: FontSize.s11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
