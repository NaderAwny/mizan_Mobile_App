import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/notification_service.dart';
import 'package:mizan/presentation/customers/customers_view.dart';
import 'package:mizan/presentation/home/home_tab_cubit.dart';
import 'package:mizan/presentation/home/widgets/custom_bottom_nav_bar.dart';
import 'package:mizan/presentation/installments/installments_view.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/app/router/routes.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notificationsCubit = getIt<NotificationsCubit>();
    // جلب العدد فور بناء الصفحة
    _notificationsCubit.fetchUnreadCount();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // عند العودة للتطبيق من الخلفية → أعد مزامنة العدد فوراً
    if (state == AppLifecycleState.resumed) {
      _notificationsCubit.fetchUnreadCount();
      // نطق أي إشعار مهم وصل في الخلفية (لو الإشعار الناطق مفعّل)
      if (getIt.isRegistered<NotificationService>()) {
        getIt<NotificationService>().refreshOnAppResume();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // كل Cubit له نطاق واضح داخل Home.
    // HomeTabCubit يخص التنقل فقط، والإشعارات مطلوبة في Header والـ Drawer.
    return BlocProvider<NotificationsCubit>.value(
      value: _notificationsCubit,
      child: BlocProvider<HomeTabCubit>(
        create: (_) => HomeTabCubit(),
        child: const _HomeScreen(),
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  void _openVoiceRecordDialog(BuildContext context) {
    context.push(Routes.createVoiceNoteRoute);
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
                  context.push(Routes.assistantRoute);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
