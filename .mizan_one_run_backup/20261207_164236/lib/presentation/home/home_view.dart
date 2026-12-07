import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/customers/customers_view.dart';
import 'package:mizan/presentation/get_profile/cubit/get_profile_cubit.dart';
import 'package:mizan/presentation/home/home_tab_cubit.dart';
import 'package:mizan/presentation/home/widgets/custom_bottom_nav_bar.dart';
import 'package:mizan/presentation/installments/installments_view.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_cubit.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_cubit.dart';
import 'package:mizan/presentation/transactions/transactions_view.dart';
import 'package:mizan/presentation/home/widgets/mizan_drawer.dart';
import 'package:mizan/presentation/home/widgets/home_dashboard_tab.dart';
import 'package:mizan/presentation/home/widgets/smart_voice_fab.dart';

// ─────────────────────────────────────────────────────────────────────────────
// HomeView — Mizan Financial Dashboard (Figma Node 3:10)
// High-performance modular architecture with smooth tab micro-interactions
// ─────────────────────────────────────────────────────────────────────────────
class SwitchHomeTabNotification extends Notification {
  final int targetIndex;
  const SwitchHomeTabNotification(this.targetIndex);
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> with WidgetsBindingObserver {
  late final NotificationsCubit _notificationsCubit;
  late final GetProfileCubit _profileCubit;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notificationsCubit = getIt<NotificationsCubit>();
    // جلب العدد فور بناء الصفحة
    _notificationsCubit.fetchUnreadCount();
    // لو الـ splash ما جابش البروفايل (فشل/timeout) نجيبه هنا تلقائياً.
    _profileCubit = getIt<GetProfileCubit>();
    if (_profileCubit.state.data == null) _profileCubit.getProfile();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // عند العودة للتطبيق من الخلفية → أعد مزامنة العدد فوراً
    if (state == AppLifecycleState.resumed) {
      _notificationsCubit.fetchUnreadCount();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    return MultiBlocProvider(
      providers: <BlocProvider<StateStreamableSource<Object?>>>[
        // GetProfileCubit lazySingleton: .value عشان الـ widget ما يقفلوش.
        BlocProvider<GetProfileCubit>.value(value: _profileCubit),
        BlocProvider<StatisticsCubit>(
          create: (_) => getIt<StatisticsCubit>()
            ..getMonthlyStatistics(now.year.toString(), now.month.toString()),
        ),
        BlocProvider<GetListTransactionCubit>(
          create: (_) =>
              getIt<GetListTransactionCubit>()..getListTransactions(),
        ),
        BlocProvider<HomeTabCubit>(create: (_) => HomeTabCubit()),
        BlocProvider<NotificationsCubit>.value(value: _notificationsCubit),
      ],
      child: const _HomeScreen(),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  void _openVoiceRecordDialog(BuildContext context) {
    Navigator.of(context).pushNamed(Routes.createVoiceNoteRoute);
  }

  @override
  Widget build(BuildContext context) {
    final HomeTabCubit tabs = context.read<HomeTabCubit>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        if (tabs.state.index != 0) tabs.selectTab(0);
      },
      child: NotificationListener<SwitchHomeTabNotification>(
        onNotification: (SwitchHomeTabNotification notification) {
          tabs.selectTab(notification.targetIndex);
          return true;
        },
        child: Scaffold(
          backgroundColor: ColorManager.background,
          drawer: const MizanDrawer(),
          body: BlocBuilder<HomeTabCubit, HomeTabState>(
            buildWhen: (HomeTabState p, HomeTabState c) => p != c,
            builder: (BuildContext context, HomeTabState tab) {
              return IndexedStack(
                index: tab.index,
                children: <Widget>[
                  const HomeDashboardTab(),
                  tab.isBuilt(1)
                      ? const TransactionsView()
                      : const SizedBox.shrink(),
                  tab.isBuilt(2)
                      ? const CustomersView()
                      : const SizedBox.shrink(),
                  tab.isBuilt(3)
                      ? const InstallmentsView()
                      : const SizedBox.shrink(),
                ],
              );
            },
          ),
          floatingActionButton: BlocSelector<HomeTabCubit, HomeTabState, bool>(
            selector: (HomeTabState s) => s.index == 0,
            builder: (BuildContext context, bool showFab) => showFab
                ? SmartVoiceFAB(onTap: () => _openVoiceRecordDialog(context))
                : const SizedBox.shrink(),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
          bottomNavigationBar: BlocSelector<HomeTabCubit, HomeTabState, int>(
            selector: (HomeTabState s) => s.index,
            builder: (BuildContext context, int currentIndex) {
              return CustomBottomNavBar(
                currentIndex: currentIndex,
                onTap: tabs.selectTab,
                onAssistantTap: () {
                  Navigator.of(context).pushNamed(Routes.assistantRoute);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
