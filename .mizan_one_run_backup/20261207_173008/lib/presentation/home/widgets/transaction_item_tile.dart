import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mizan/domain/model/get_list_transactions_model/get_list_transactions_model.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart';

class TransactionItemTile extends StatelessWidget {
  static final NumberFormat _amountFormat = NumberFormat('#,##0.##');

  final GetListTransactionsModel transaction;

  const TransactionItemTile({super.key, required this.transaction});

  bool get _isIncome {
    final String t = transaction.type.toLowerCase();
    return t == 'sale' ||
        t == AppStrings.quickSale ||
        t == 'collect' ||
        t == AppStrings.quickCollect ||
        t == 'income';
  }

  String _getSubtitle() {
    final String t = transaction.type.toLowerCase();
    final bool isCash =
        transaction.paymentMethod.toLowerCase() == 'cash' ||
        transaction.paymentMethod == AppStrings.cash;

    if (t == 'sale' || t == AppStrings.quickSale) {
      return isCash
          ? AppStrings.transactionItemTileText1
          : AppStrings.transactionItemTileText2;
    } else if (t == 'purchase' || t == AppStrings.quickPurchase) {
      return isCash
          ? AppStrings.transactionItemTileText3
          : AppStrings.transactionItemTileText4;
    } else if (t == 'collect' || t == AppStrings.quickCollect) {
      return AppStrings.transactionItemTileText5;
    } else if (t == 'pay' || t == AppStrings.quickPay) {
      return AppStrings.transactionItemTileText6;
    }
    return transaction.type;
  }

  String _formatDate(String rawDate) {
    if (rawDate.isEmpty) return "";
    try {
      final DateTime dt = parseServerTime(rawDate);
      final DateTime now = DateTime.now();
      final DateTime today = DateTime(now.year, now.month, now.day);
      final DateTime txDay = DateTime(dt.year, dt.month, dt.day);

      final int hour = dt.hour > 12
          ? dt.hour - 12
          : dt.hour == 0
          ? 12
          : dt.hour;
      final String minute = dt.minute.toString().padLeft(2, '0');
      final String period = dt.hour >= 12
          ? AppStrings.transactionItemTileText7
          : AppStrings.transactionItemTileText8;
      final String timeStr = "$hour:$minute $period";

      if (txDay == today) {
        return "اليوم، $timeStr";
      } else if (txDay == today.subtract(const Duration(days: 1))) {
        return "أمس، $timeStr";
      } else {
        const List<String> monthsArabic = <String>[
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
        return AppStrings.transactionItemTileText21(
          dt.day,
          monthsArabic[dt.month - 1],
          timeStr,
        );
      }
    } catch (_) {
      return rawDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isIncome = _isIncome;
    final Color amountColor = isIncome
        ? ColorManager.success
        : ColorManager.error;
    final Color iconColor = isIncome
        ? ColorManager.success
        : ColorManager.error;
    final Color iconBgColor = isIncome
        ? ColorManager.successContainer
        : ColorManager.errorContainer;
    final String icon = isIncome
        ? IconAssets.arrowDownLeft
        : IconAssets.arrowUpRight;
    final String amountPrefix = isIncome ? "+ " : "- ";
    final String formattedAmount = AppStrings.transactionItemTileText22(
      amountPrefix,
      _amountFormat.format(transaction.amount),
    );

    final String title = transaction.contactName.trim().isNotEmpty
        ? transaction.contactName.trim()
        : AppStrings.transactionItemTileText23;

    final String dateStr = _formatDate(
      effectiveTransactionTime(
        transaction.transactionDate,
        transaction.createdAt,
      ).toUtc().toIso8601String(),
    );

    return Container(
      margin: EdgeInsets.only(bottom: AppMargin.m8.h),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withAlpha(4),
            blurRadius: AppSize.s6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => TransactionDetailsView(
                  transactionId: transaction.id,
                  id: transaction.id,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(AppRadius.r14.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p12.w,
              vertical: AppPadding.p10.h,
            ),
            child: Row(
              children: <Widget>[
                // Icon
                Container(
                  width: AppSize.s38.r,
                  height: AppSize.s38.r,
                  decoration: BoxDecoration(
                    color: iconBgColor,
                    borderRadius: BorderRadius.circular(AppRadius.r10.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      icon,
                      width: AppSize.s18.r,
                      height: AppSize.s18.r,
                      colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                    ),
                  ),
                ),

                SizedBox(width: AppSize.s10.w),

                // Content
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      // Title & Subtitle
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: getBoldStyle(
                                color: ColorManager.textPrimary,
                                fontSize: FontSize.s12,
                              ),
                            ),
                            SizedBox(height: AppSize.s2.h),
                            Text(
                              _getSubtitle(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: getRegularStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s10,
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(width: AppSize.s12.w),

                      // Amount & Date
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Text(
                            formattedAmount,
                            style: getBoldStyle(
                              color: amountColor,
                              fontSize: FontSize.s12,
                            ),
                          ),
                          SizedBox(height: AppSize.s2.h),
                          Text(
                            dateStr,
                            style: getRegularStyle(
                              color: ColorManager.textTertiary,
                              fontSize: FontSize.s9,
                            ),
                          ),
                        ],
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
