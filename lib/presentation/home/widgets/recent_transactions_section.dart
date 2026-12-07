import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/domain/model/get_list_transactions_model/get_list_transactions_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/home/widgets/recent_transactions_empty_state.dart';
import 'package:mizan/presentation/home/widgets/recent_transactions_loading_state.dart';
import 'package:mizan/presentation/home/widgets/transaction_item_tile.dart';

class RecentTransactionsSection extends StatelessWidget {
  final List<GetListTransactionsModel>? transactions;
  final bool isLoading;

  const RecentTransactionsSection({
    super.key,
    this.transactions,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final List<GetListTransactionsModel> list =
        transactions ?? const <GetListTransactionsModel>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Section Header: "آخر العمليات" + "عرض الكل"
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Text(
              AppStrings.recentTransactionsSectionText1,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s15,
              ),
            ),
            GestureDetector(
              onTap: () {
                context.push(Routes.transactionsRoute);
              },
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: AppPadding.p4.h,
                  horizontal: AppPadding.p2.w,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      AppStrings.viewAll,
                      style: getBoldStyle(
                        color: ColorManager.primary,
                        fontSize: FontSize.s12,
                      ),
                    ),
                    SizedBox(width: AppSize.s3.w),
                    Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: AppSize.s11.r,
                      color: ColorManager.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: AppSize.s10.h),

        if (isLoading && list.isEmpty)
          const RecentTransactionsLoadingState()
        else if (list.isEmpty)
          const RecentTransactionsEmptyState()
        else
          Column(
            children: list
                .take(5)
                .map(
                  (GetListTransactionsModel tx) => RepaintBoundary(
                    child: TransactionItemTile(transaction: tx),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}
