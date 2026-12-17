import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/di/di.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/get_profile_model/get_profile_model.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/get_profile/cubit/get_profile_cubit.dart';
import 'package:mizan/presentation/get_profile/cubit/get_profile_state.dart';
import 'package:mizan/presentation/home/widgets/hero_balance_card.dart';
import 'package:mizan/presentation/home/widgets/home_header.dart';
import 'package:mizan/presentation/home/widgets/quick_actions_bar.dart';
import 'package:mizan/presentation/home/widgets/recent_transactions_section.dart';
import 'package:mizan/presentation/imported_payments/widgets/imported_payments_entry_card.dart';
import 'package:mizan/presentation/reminders/widgets/mizan_results_card.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_cubit.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_state.dart';

class HomeDashboardTab extends StatefulWidget {
  const HomeDashboardTab({super.key});

  @override
  State<HomeDashboardTab> createState() => _HomeDashboardTabState();
}

class _HomeDashboardTabState extends State<HomeDashboardTab> {
  late final GetProfileCubit _profileCubit;
  late final StatisticsCubit _statisticsCubit;
  late final GetListTransactionCubit _transactionsCubit;

  @override
  void initState() {
    super.initState();
    _profileCubit = getIt<GetProfileCubit>();
    _statisticsCubit = getIt<StatisticsCubit>();
    _transactionsCubit = getIt<GetListTransactionCubit>();

    if (_profileCubit.state.data == null) _profileCubit.getProfile();
    final DateTime now = DateTime.now();
    _statisticsCubit.getMonthlyStatistics(
      now.year.toString(),
      now.month.toString(),
    );
    _transactionsCubit.getListTransactions();
  }

  @override
  void dispose() {
    // الـ ProfileCubit singleton تابع للتطبيق ولا يتم إغلاقه هنا.
    unawaited(_statisticsCubit.close());
    unawaited(_transactionsCubit.close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: RefreshIndicator(
        color: ColorManager.primary,
        backgroundColor: ColorManager.surface,
        onRefresh: () async {
          final DateTime now = DateTime.now();
          await Future.wait(<Future<void>>[
            _profileCubit.getProfile(silent: true),
            _statisticsCubit.getMonthlyStatistics(
              now.year.toString(),
              now.month.toString(),
              silent: true,
            ),
            _transactionsCubit.getListTransactions(silent: true),
          ]);
        },
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p16.w,
            vertical: AppPadding.p12.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // 1. Top Header Bar (Real Profile & Shop data)
              BlocProvider<GetProfileCubit>.value(
                value: _profileCubit,
                child: BlocBuilder<GetProfileCubit, GetProfileState>(
                  buildWhen: (GetProfileState p, GetProfileState c) =>
                      p.data != c.data,
                  builder:
                      (BuildContext context, GetProfileState profileState) {
                        final GetProfileModel? profile = profileState.data;
                        final String userName =
                            (profile != null && profile.firstName.isNotEmpty)
                            ? "${profile.firstName} ${profile.lastName}".trim()
                            : AppStrings.homeWelcomeUser;
                        final String shopName =
                            profile?.shop?.shopName.isNotEmpty == true
                            ? profile!.shop!.shopName
                            : AppStrings.homeDefaultShop;
                        return HomeHeader(
                          userName: userName,
                          shopName: shopName,
                        );
                      },
                ),
              ),

              SizedBox(height: AppSize.s14.h),

              // 2 & 3 & 4. Hero Card + Quick Actions + Monthly Summary Card (Real Statistics Data)
              BlocProvider<StatisticsCubit>.value(
                value: _statisticsCubit,
                child: BlocBuilder<StatisticsCubit, StatisticsState>(
                  buildWhen: (StatisticsState p, StatisticsState c) =>
                      p.data != c.data,
                  builder: (BuildContext context, StatisticsState statsState) {
                    final StatisticsPageModel? stats = statsState.data;
                    final double totalSales = (stats?.totalSales ?? 0)
                        .toDouble();
                    final double totalPurchases = (stats?.totalPurchases ?? 0)
                        .toDouble();
                    final double totalBalance = (stats?.balance ?? 0)
                        .toDouble();

                    return Column(
                      children: <Widget>[
                        // Hero Financial Balance Card (Compact & Fitted)
                        HeroBalanceCard(
                          totalBalance: totalBalance,
                          totalDebts: totalSales,
                          totalPayables: totalPurchases,
                          currency: AppStrings.currencyEgp,
                          statistics: stats,
                        ),

                        SizedBox(height: AppSize.s14.h),

                        // Quick Financial Actions (بيع، شراء، تحصيل، دفع)
                        const QuickActionsBar(),
                      ],
                    );
                  },
                ),
              ),

              SizedBox(height: AppSize.s14.h),

              // 4.5 Mizan Results Card (تذكيرات واتساب + نتيجة التحصيل)
              const MizanResultsCard(),

              SizedBox(height: AppSize.s14.h),

              // 4.6 Imported Payments Inbox (عمليات وصلت من المحفظة)
              const ImportedPaymentsEntryCard(),

              SizedBox(height: AppSize.s14.h),

              // 5. Recent Activity & Transactions Section (Real Data from API)
              BlocProvider<GetListTransactionCubit>.value(
                value: _transactionsCubit,
                child:
                    BlocBuilder<
                      GetListTransactionCubit,
                      GetListTransactionState
                    >(
                      buildWhen:
                          (
                            GetListTransactionState p,
                            GetListTransactionState c,
                          ) =>
                              p.data != c.data ||
                              (p.flowState is LoadingState) !=
                                  (c.flowState is LoadingState),
                      builder:
                          (
                            BuildContext context,
                            GetListTransactionState txState,
                          ) {
                            return RecentTransactionsSection(
                              transactions: txState.data,
                              isLoading: txState.flowState is LoadingState,
                            );
                          },
                    ),
              ),

              SizedBox(height: AppSize.s64.h),
            ],
          ),
        ),
      ),
    );
  }
}
