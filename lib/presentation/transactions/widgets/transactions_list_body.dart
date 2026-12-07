import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/get_list_transactions_model/get_list_transactions_model.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_state.dart';
import 'package:mizan/presentation/transactions/widgets/transaction_card_item.dart';
import 'package:mizan/presentation/transactions/widgets/transactions_empty_sliver.dart';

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
            TransactionsEmptySliver(
              hasSearchQuery: searchQuery.isNotEmpty,
              onAddTransaction: onAddTransaction,
            )
          else
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
              sliver: SliverList.builder(
                itemCount: flatRows.length,
                itemBuilder: (BuildContext context, int index) {
                  final Object row = flatRows[index];
                  if (row is String) {
                    return Padding(
                      key: ValueKey<String>('tx_date_$row'),
                      padding: EdgeInsets.only(
                        top: AppPadding.p14.h,
                        bottom: AppPadding.p8.h,
                      ),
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
                  return TransactionCardItem(
                    key: ValueKey<String>(tx.id),
                    transaction: tx,
                  );
                },
              ),
            ),
          if (state.isLoadingMore)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: AppPadding.p20),
                child: Center(
                  child: CircularProgressIndicator(color: ColorManager.primary),
                ),
              ),
            ),
          SliverToBoxAdapter(child: SizedBox(height: AppSize.s80.h)),
        ],
      ),
    );
  }
}
