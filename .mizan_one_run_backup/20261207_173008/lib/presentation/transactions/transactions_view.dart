// ─────────────────────────────────────────────────────────────
// TransactionsView — Mizan design system & Figma Node #3:116 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/home/home_view.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_state.dart';
import 'package:mizan/presentation/transactions/widgets/transactions_list_body.dart';
import 'package:mizan/presentation/transactions/widgets/transaction_type_option.dart';
import 'package:mizan/presentation/transactions/widgets/transactions_filter_tabs.dart';
import 'package:mizan/presentation/transactions/widgets/transactions_search_bar.dart';

class TransactionsView extends StatelessWidget {
  const TransactionsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GetListTransactionCubit>(
      create: (_) => getIt<GetListTransactionCubit>()..getListTransactions(),
      child: const _TransactionsScreen(),
    );
  }
}

class _TransactionsScreen extends StatefulWidget {
  const _TransactionsScreen();

  @override
  State<_TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<_TransactionsScreen> {
  final ScrollController _scrollController = ScrollController();
  late final TextEditingController _searchController;

  static const List<String> _filterTabs = <String>[
    AppStrings.allTransactions,
    AppStrings.quickSale,
    AppStrings.quickPurchase,
    AppStrings.quickCollect,
    AppStrings.quickPay,
  ];

  static const List<String?> _filterTypeValues = <String?>[
    null,
    "Sale",
    "Purchase",
    "Collect",
    "Pay",
  ];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      final double maxScroll = _scrollController.position.maxScrollExtent;
      final double currentScroll = _scrollController.position.pixels;
      if (currentScroll >= (maxScroll * 0.8)) {
        context.read<GetListTransactionCubit>().loadMoreTransactions();
      }
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onFilterTabChanged(int index) {
    final String? selectedType = _filterTypeValues[index];
    context.read<GetListTransactionCubit>().selectFilter(index, selectedType);
  }

  void _handleBack() {
    if (_searchController.text.isNotEmpty) {
      _searchController.clear();
      context.read<GetListTransactionCubit>().searchTransactions('');
      return;
    }
    final int currentFilter = context
        .read<GetListTransactionCubit>()
        .state
        .selectedFilterIndex;
    if (currentFilter != 0) {
      _onFilterTabChanged(0);
      return;
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
      return;
    }
    const SwitchHomeTabNotification(0).dispatch(context);
  }

  void _showTransactionTypePicker(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: ColorManager.transparent,
      builder: (BuildContext ctx) => Container(
        padding: EdgeInsets.all(AppPadding.p20.r),
        decoration: BoxDecoration(
          color: ColorManager.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.r24.r),
            topRight: Radius.circular(AppRadius.r24.r),
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: ColorManager.black.withAlpha(20),
              blurRadius: AppSize.s20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Container(
                width: AppSize.s44.w,
                height: AppSize.s4.h,
                decoration: BoxDecoration(
                  color: ColorManager.borderDark,
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                ),
              ),
            ),
            SizedBox(height: AppSize.s16.h),
            Text(
              AppStrings.transactionsViewText1,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSize.s4.h),
            Text(
              AppStrings.transactionsViewText2,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s12,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSize.s20.h),
            TransactionTypeOption(
              icon: IconAssets.shoppingBag,
              title: AppStrings.transactionsViewText3,
              subtitle: AppStrings.transactionsViewText4,
              color: ColorManager.primary,
              bgColor: ColorManager.lightPrimary,
              onTap: () {
                Navigator.pop(ctx);
                Navigator.pushNamed(context, Routes.quickSaleRoute).then((_) {
                  if (context.mounted) {
                    context
                        .read<GetListTransactionCubit>()
                        .getListTransactions();
                  }
                });
              },
            ),
            SizedBox(height: AppSize.s10.h),
            TransactionTypeOption(
              icon: IconAssets.arrowUpRight,
              title: AppStrings.transactionsViewText5,
              subtitle: AppStrings.transactionsViewText6,
              color: ColorManager.secondary,
              bgColor: ColorManager.lightSecondary,
              onTap: () {
                Navigator.pop(ctx);
                Navigator.pushNamed(context, Routes.quickPurchaseRoute).then((
                  _,
                ) {
                  if (context.mounted) {
                    context
                        .read<GetListTransactionCubit>()
                        .getListTransactions();
                  }
                });
              },
            ),
            SizedBox(height: AppSize.s16.h),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.background,
      appBar: AppBar(
        backgroundColor: ColorManager.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: Padding(
          padding: EdgeInsets.all(AppPadding.p8.r),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.border, width: AppSize.s1),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: ColorManager.textPrimary,
                size: AppSize.s16.r,
              ),
              onPressed: _handleBack,
            ),
          ),
        ),
        title: Column(
          children: <Widget>[
            Text(
              AppStrings.financialTransactions,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
            ),
            SizedBox(height: AppSize.s2.h),
            Text(
              AppStrings.transactionsSubtitle,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s11,
              ),
            ),
          ],
        ),
        actions: <Widget>[
          Padding(
            padding: EdgeInsets.only(left: AppPadding.p12.w),
            child: Container(
              width: AppSize.s38.r,
              height: AppSize.s38.r,
              decoration: BoxDecoration(
                color: ColorManager.surfaceVariant,
                shape: BoxShape.circle,
                border: Border.all(
                  color: ColorManager.border,
                  width: AppSize.s1,
                ),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.notifications_none_rounded,
                  color: ColorManager.textPrimary,
                  size: AppSize.s20.r,
                ),
                onPressed: () {
                  Navigator.pushNamed(context, Routes.notificationsRoute);
                },
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          // Pinned Search Bar & Horizontal Filter Tabs (Figma Node #3:116)
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppPadding.p16.w,
              AppPadding.p12.h,
              AppPadding.p16.w,
              AppPadding.p8.h,
            ),
            child: Column(
              children: <Widget>[
                // Search Bar with real-time filtering without full screen loading
                TransactionsSearchBar(
                  controller: _searchController,
                  onChanged: (String query) {
                    context.read<GetListTransactionCubit>().searchTransactions(
                      query,
                    );
                  },
                  onClear: () {
                    context.read<GetListTransactionCubit>().searchTransactions(
                      '',
                    );
                  },
                ),
                SizedBox(height: AppSize.s10.h),
                // Horizontal Filter Tabs Pills
                BlocSelector<
                  GetListTransactionCubit,
                  GetListTransactionState,
                  int
                >(
                  selector: (GetListTransactionState state) =>
                      state.selectedFilterIndex,
                  builder: (BuildContext context, int selectedFilterIndex) {
                    return TransactionsFilterTabs(
                      tabs: _filterTabs,
                      selectedIndex: selectedFilterIndex,
                      onTabSelected: _onFilterTabChanged,
                    );
                  },
                ),
              ],
            ),
          ),

          // Transactions List with State Handling
          Expanded(
            child:
                BlocBuilder<GetListTransactionCubit, GetListTransactionState>(
                  buildWhen:
                      (
                        GetListTransactionState prev,
                        GetListTransactionState curr,
                      ) =>
                          prev.flowState != curr.flowState ||
                          prev.data != curr.data ||
                          prev.groupedRows != curr.groupedRows ||
                          prev.searchQuery != curr.searchQuery ||
                          prev.selectedFilterIndex !=
                              curr.selectedFilterIndex ||
                          prev.isLoadingMore != curr.isLoadingMore ||
                          prev.hasMore != curr.hasMore,
                  builder:
                      (BuildContext context, GetListTransactionState state) {
                        final Widget content = TransactionsListBody(
                          scrollController: _scrollController,
                          state: state,
                          onAddTransaction: () =>
                              _showTransactionTypePicker(context),
                        );
                        return state.flowState?.renderFullScreen(
                              context,
                              content: content,
                              onRetry: () => context
                                  .read<GetListTransactionCubit>()
                                  .getListTransactions(),
                            ) ??
                            content;
                      },
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        heroTag: 'transactions_fab',
        backgroundColor: ColorManager.primary,
        elevation: AppElevation.e4,
        shape: const CircleBorder(),
        onPressed: () => _showTransactionTypePicker(context),
        child: const Icon(
          Icons.add_rounded,
          color: ColorManager.white,
          size: AppSize.s28,
        ),
      ),
    );
  }
}
