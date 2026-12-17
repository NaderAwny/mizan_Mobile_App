// ─────────────────────────────────────────────────────────────
// TransactionsView — Mizan design system & Figma Node #3:116 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/di.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer_impl.dart';
import 'package:mizan/presentation/home.dart';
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
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: ColorManager.background,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppRadius.r24.r),
            topRight: Radius.circular(AppRadius.r24.r),
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: ColorManager.black.withAlpha(20),
              blurRadius: 20,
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
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: ColorManager.borderDark,
                  borderRadius: BorderRadius.circular(AppRadius.r10.r),
                ),
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              "تسجيل عملية مالية جديدة",
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            Text(
              "اختر نوع العملية التي تريد توثيقها في ميزان",
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s12,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20.h),
            _TransactionTypeOption(
              icon: IconAssets.shoppingBag,
              title: "عملية بيع جديدة",
              subtitle: "تسجيل فاتورة مبيعات لعميل (كاش أو تقسيط)",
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
            SizedBox(height: 10.h),
            _TransactionTypeOption(
              icon: IconAssets.arrowUpRight,
              title: "عملية شراء جديدة",
              subtitle: "تسجيل فاتورة مشتريات من مورد (كاش أو تقسيط)",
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
            SizedBox(height: 16.h),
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
          padding: EdgeInsets.all(8.r),
          child: Container(
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              shape: BoxShape.circle,
              border: Border.all(color: ColorManager.border, width: 1),
            ),
            child: IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: ColorManager.textPrimary,
                size: 16.r,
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
            SizedBox(height: 2.h),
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
            padding: EdgeInsets.only(left: 12.w),
            child: Container(
              width: 38.r,
              height: 38.r,
              decoration: BoxDecoration(
                color: ColorManager.surfaceVariant,
                shape: BoxShape.circle,
                border: Border.all(color: ColorManager.border, width: 1),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.notifications_none_rounded,
                  color: ColorManager.textPrimary,
                  size: 20.r,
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
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
            child: Column(
              children: <Widget>[
                // Search Bar with real-time filtering without full screen loading
                _TransactionsSearchBar(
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
                SizedBox(height: 10.h),
                // Horizontal Filter Tabs Pills
                BlocSelector<
                  GetListTransactionCubit,
                  GetListTransactionState,
                  int
                >(
                  selector: (GetListTransactionState state) =>
                      state.selectedFilterIndex,
                  builder: (BuildContext context, int selectedFilterIndex) {
                    return _TransactionsFilterTabs(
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
        elevation: 4,
        shape: const CircleBorder(),
        onPressed: () => _showTransactionTypePicker(context),
        child: const Icon(
          Icons.add_rounded,
          color: ColorManager.white,
          size: 28,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Search Bar with Real-time Filtering (Figma Node #3:116)
// ─────────────────────────────────────────────────────────────
class _TransactionsSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const _TransactionsSearchBar({
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.h,
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border, width: 1.2),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: ColorManager.shadowWarm,
            offset: Offset(0, 2),
            blurRadius: 6,
          ),
        ],
      ),
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: controller,
        builder: (BuildContext context, TextEditingValue value, _) {
          return TextField(
            controller: controller,
            onChanged: onChanged,
            style: getMediumStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s13,
            ),
            textAlignVertical: TextAlignVertical.center,
            decoration: InputDecoration(
              isDense: true,
              filled: true,
              fillColor: ColorManager.surface,
              hintText: AppStrings.searchTransactionsHint,
              hintStyle: getRegularStyle(
                color: ColorManager.textTertiary,
                fontSize: FontSize.s12,
              ),
              prefixIcon: Icon(
                Icons.search_rounded,
                color: ColorManager.textTertiary,
                size: 20.r,
              ),
              suffixIcon: value.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(
                        Icons.close_rounded,
                        color: ColorManager.textSecondary,
                        size: 18.r,
                      ),
                      onPressed: () {
                        controller.clear();
                        onClear();
                      },
                    )
                  : null,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 12.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.r14.r),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.r14.r),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppRadius.r14.r),
                borderSide: const BorderSide(
                  color: ColorManager.primary,
                  width: 1.2,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Horizontal Filter Pills Bar (Figma Node #3:116)
// ─────────────────────────────────────────────────────────────
class _TransactionsFilterTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  const _TransactionsFilterTabs({
    required this.tabs,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: tabs.length,
        separatorBuilder: (_, _) => SizedBox(width: 8.w),
        itemBuilder: (BuildContext context, int index) {
          final bool isSelected = selectedIndex == index;
          return Material(
            color: ColorManager.transparent,
            child: InkWell(
              onTap: () => onTabSelected(index),
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 7.h),
                decoration: BoxDecoration(
                  color: isSelected
                      ? ColorManager.primary
                      : ColorManager.surface,
                  borderRadius: BorderRadius.circular(AppRadius.r20.r),
                  border: Border.all(
                    color: isSelected
                        ? ColorManager.primary
                        : ColorManager.border,
                    width: 1.0,
                  ),
                  boxShadow: isSelected
                      ? <BoxShadow>[
                          BoxShadow(
                            color: ColorManager.primary.withAlpha(40),
                            offset: const Offset(0, 2),
                            blurRadius: 5,
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Text(
                    tabs[index],
                    style: getMediumStyle(
                      color: isSelected
                          ? ColorManager.white
                          : ColorManager.textSecondary,
                      fontSize: FontSize.s12,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// New Transaction Type Option for Bottom Sheet
// ─────────────────────────────────────────────────────────────
class _TransactionTypeOption extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color bgColor;
  final VoidCallback onTap;

  const _TransactionTypeOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r14.r),
        border: Border.all(color: ColorManager.border),
      ),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.r14.r),
          child: Padding(
            padding: EdgeInsets.all(14.r),
            child: Row(
              children: <Widget>[
                Container(
                  width: 44.r,
                  height: 44.r,
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      icon,
                      width: 22.r,
                      height: 22.r,
                      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                    ),
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s13,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: getRegularStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s11,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_back_ios_new_rounded,
                  size: 14.r,
                  color: ColorManager.textTertiary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
