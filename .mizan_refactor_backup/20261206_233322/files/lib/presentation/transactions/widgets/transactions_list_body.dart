import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/date_utils.dart';
import 'package:mizan/domain/model/get_list_transactions_model.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/constants_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_state.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart';

class TransactionsListBody extends StatelessWidget {
  final ScrollController scrollController;
  final GetListTransactionState state;
  final VoidCallback onAddTransaction;

  const TransactionsListBody({
    super.key,
    required this.scrollController,
    required this.state,
    required this.onAddTransaction,
  });

  @override
  Widget build(BuildContext context) {
    final List<Object> flatRows = state.groupedRows;
    final String searchQuery = state.searchQuery.trim();

    return RefreshIndicator(
      onRefresh: () =>
          context.read<GetListTransactionCubit>().getListTransactions(),
      color: ColorManager.primary,
      child: CustomScrollView(
        controller: scrollController,
        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: <Widget>[
          if (flatRows.isEmpty)
            _TransactionsEmptySliver(
              hasSearchQuery: searchQuery.isNotEmpty,
              onAddTransaction: onAddTransaction,
            )
          else
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              sliver: SliverList.builder(
                itemCount: flatRows.length,
                itemBuilder: (BuildContext context, int index) {
                  final Object row = flatRows[index];
                  if (row is String) {
                    return Padding(
                      key: ValueKey<String>('tx_date_$row'),
                      padding: EdgeInsets.only(top: 14.h, bottom: 8.h),
                      child: Text(
                        row,
                        style: getBoldStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    );
                  }

                  final GetListTransactionsModel tx =
                      row as GetListTransactionsModel;
                  return _TransactionCardItem(
                    key: ValueKey<String>(tx.id),
                    transaction: tx,
                  );
                },
              ),
            ),
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.0),
                child: Center(
                  child: CircularProgressIndicator(color: ColorManager.primary),
                ),
              ),
            ),
          SliverToBoxAdapter(child: SizedBox(height: 80.h)),
        ],
      ),
    );
  }
}

class _TransactionsEmptySliver extends StatelessWidget {
  final bool hasSearchQuery;
  final VoidCallback onAddTransaction;

  const _TransactionsEmptySliver({
    required this.hasSearchQuery,
    required this.onAddTransaction,
  });

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 76.r,
                height: 76.r,
                decoration: const BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    ImageAssets.illustrationEmpty,
                    width: 44.r,
                    height: 44.r,
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                hasSearchQuery
                    ? 'لا توجد نتائج مطابقة لبحثك'
                    : AppStrings.noTransactionsTitle,
                textAlign: TextAlign.center,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s15,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                hasSearchQuery
                    ? 'تأكد من كتابة الاسم أو رقم المعاملة بشكل صحيح'
                    : AppStrings.noTransactionsSubtitle,
                textAlign: TextAlign.center,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s12,
                  height: 1.4,
                ),
              ),
              if (!hasSearchQuery) ...<Widget>[
                SizedBox(height: 24.h),
                ElevatedButton.icon(
                  onPressed: onAddTransaction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 10.h,
                    ),
                  ),
                  icon: Icon(
                    Icons.add_rounded,
                    color: ColorManager.white,
                    size: 18.r,
                  ),
                  label: Text(
                    AppStrings.recordFirstTransaction,
                    style: getBoldStyle(
                      color: ColorManager.white,
                      fontSize: FontSize.s13,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TransactionCardItem extends StatelessWidget {
  final GetListTransactionsModel transaction;

  const _TransactionCardItem({super.key, required this.transaction});

  bool get _isIncome {
    final String t = transaction.type.toLowerCase();
    return t == 'sale' ||
        t == 'بيع' ||
        t == 'collect' ||
        t == 'تحصيل' ||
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
      final String period = dt.hour >= 12 ? 'م' : 'ص';
      return '$hour:$minute $period';
    } catch (_) {
      return '';
    }
  }

  String _getTitle() {
    final String t = transaction.type.toLowerCase();
    final bool isCash =
        transaction.paymentMethod.toLowerCase() == 'cash' ||
        transaction.paymentMethod == 'كاش';

    if (t == 'sale' || t == 'بيع') {
      return isCash ? 'فاتورة مبيعات نقدية' : 'فاتورة مبيعات آجل';
    } else if (t == 'purchase' || t == 'شراء') {
      return isCash ? 'شراء بضاعة (نقدي)' : 'شراء بضاعة (آجل)';
    } else if (t == 'collect' || t == 'تحصيل') {
      return 'تحصيل دفعة مالية';
    } else if (t == 'pay' || t == 'دفع') {
      return 'سداد دفعة للمورد';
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
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border, width: 1.0),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.shadowWarm,
            offset: Offset(0, 2),
            blurRadius: 6,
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
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Row(
              children: <Widget>[
                Container(
                  width: 40.r,
                  height: 40.r,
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
                      width: 18.r,
                      height: 18.r,
                      colorFilter: ColorFilter.mode(
                        isIncome ? ColorManager.success : ColorManager.error,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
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
                      SizedBox(height: 3.h),
                      Row(
                        children: <Widget>[
                          Flexible(
                            child: Text(
                              transaction.contactName.isNotEmpty
                                  ? transaction.contactName
                                  : 'عميل نقدي',
                              style: getRegularStyle(
                                color: ColorManager.textSecondary,
                                fontSize: FontSize.s11,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (transaction.isInstallment) ...<Widget>[
                            SizedBox(width: 6.w),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 6.w,
                                vertical: 1.h,
                              ),
                              decoration: BoxDecoration(
                                color: ColorManager.lightSecondary,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r4.r,
                                ),
                              ),
                              child: Text(
                                'قسط',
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
                      SizedBox(height: 3.h),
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
