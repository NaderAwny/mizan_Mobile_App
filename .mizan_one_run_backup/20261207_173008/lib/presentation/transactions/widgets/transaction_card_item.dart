import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/domain/model/get_list_transactions_model/get_list_transactions_model.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart';

class TransactionCardItem extends StatelessWidget {
  final GetListTransactionsModel transaction;

  const TransactionCardItem({super.key, required this.transaction});

  bool get _isIncome {
    final String t = transaction.type.toLowerCase();
    return t == 'sale' ||
        t == AppStrings.quickSale ||
        t == 'collect' ||
        t == AppStrings.quickCollect ||
        t == 'income';
  }

  String _formatTime(String rawDate) {
    if (rawDate.isEmpty) return '';
    try {
      final DateTime dt = parseServerTime(rawDate);
      final int hour = dt.hour > 12
          ? dt.hour - 12
          : dt.hour == 0
          ? 12
          : dt.hour;
      final String minute = dt.minute.toString().padLeft(2, '0');
      final String period = dt.hour >= 12
          ? AppStrings.transactionItemTileText7
          : AppStrings.transactionItemTileText8;
      return '$hour:$minute $period';
    } catch (_) {
      return '';
    }
  }

  String _getTitle() {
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

  @override
  Widget build(BuildContext context) {
    final bool isIncome = _isIncome;
    final String amountPrefix = isIncome ? '+' : '-';
    final Color amountColor = isIncome
        ? ColorManager.success
        : ColorManager.error;
    final String timeStr = _formatTime(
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
          onTap: () async {
            final Object? result = await Navigator.push(
              context,
              MaterialPageRoute<Object>(
                builder: (BuildContext context) => TransactionDetailsView(
                  transactionId: transaction.id,
                  id: transaction.id,
                ),
              ),
            );
            if (result == true && context.mounted) {
              context.read<GetListTransactionCubit>().getListTransactions();
            }
          },
          borderRadius: BorderRadius.circular(AppRadius.r14.r),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p12.h,
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: AppSize.s40.r,
                  height: AppSize.s40.r,
                  decoration: BoxDecoration(
                    color: isIncome
                        ? ColorManager.successContainer
                        : ColorManager.errorContainer,
                    borderRadius: BorderRadius.circular(AppRadius.r10.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      isIncome
                          ? IconAssets.arrowDownLeft
                          : IconAssets.arrowUpRight,
                      width: AppSize.s18.r,
                      height: AppSize.s18.r,
                      colorFilter: ColorFilter.mode(
                        isIncome ? ColorManager.success : ColorManager.error,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSize.s12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Text(
                        _getTitle(),
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: AppSize.s3.h),
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              transaction.contactName.isNotEmpty
                                  ? transaction.contactName
                                  : AppStrings.transactionCardItemText1,
                              style: getRegularStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s11,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (transaction.isInstallment) ...<Widget>[
                            SizedBox(width: AppSize.s6.w),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppPadding.p6.w,
                                vertical: AppPadding.p1.h,
                              ),
                              decoration: BoxDecoration(
                                color: ColorManager.lightSecondary,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r4.r,
                                ),
                              ),
                              child: Text(
                                AppStrings.installmentCountSuffix,
                                style: getMediumStyle(
                                  color: ColorManager.secondary,
                                  fontSize: FontSize.s9,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      '$amountPrefix${transaction.amount} ${AppConstants.defaultCurrency}',
                      textDirection: TextDirection.ltr,
                      style: getBoldStyle(
                        color: amountColor,
                        fontSize: FontSize.s13,
                      ),
                    ),
                    if (timeStr.isNotEmpty) ...<Widget>[
                      SizedBox(height: AppSize.s3.h),
                      Text(
                        timeStr,
                        style: getRegularStyle(
                          color: ColorManager.textTertiary,
                          fontSize: FontSize.s10,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
