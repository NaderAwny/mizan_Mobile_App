import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/statistics/widgets/statistics_sections.dart';

class TransactionPartnerRow extends StatelessWidget {
  const TransactionPartnerRow({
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
        : (txn.partyName.isNotEmpty
              ? txn.partyName
              : AppStrings.insightsServiceText1);
    final String initial = name.isNotEmpty
        ? name[0]
        : AppStrings.assistantMessageSectionsText1;
    final String amount = StatisticsFormatters.amountFormat.format(txn.amount);
    final String opType = txn.operationType.toLowerCase();
    final bool isSale =
        opType.contains('sale') || opType.contains(AppStrings.quickSale);
    final Color amountColor = isSale
        ? ColorManager.success
        : ColorManager.error;

    final String typeArabic = isSale
        ? AppStrings.quickSale
        : AppStrings.quickPurchase;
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
                SizedBox(height: AppSize.s3.h),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p6.w,
                    vertical: AppPadding.p1.h,
                  ),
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
            SizedBox(width: AppSize.s8.w),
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
                  SizedBox(height: AppSize.s2.h),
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
            SizedBox(width: AppSize.s10.w),
            Container(
              width: AppSize.s38.r,
              height: AppSize.s38.r,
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
