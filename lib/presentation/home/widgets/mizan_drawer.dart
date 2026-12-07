// ─────────────────────────────────────────────────────────────────────────────
// MizanDrawer — App navigation drawer (Figma Node 2218-9)
// Simple, fast, no cubit — pure navigation widget
// ─────────────────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/presentation/home/home_view.dart';
import 'package:mizan/presentation/home/widgets/drawer_header.dart' as mizan;
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/home/widgets/drawer_footer.dart';
import 'package:mizan/presentation/home/widgets/drawer_item.dart';

class MizanDrawer extends StatelessWidget {
  const MizanDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: ColorManager.surface,
      width: 0.75.sw,
      child: SafeArea(
        child: Column(
          children: <Widget>[
            // ── Header / Logo area ───────────────────────────────────────────
            const mizan.DrawerHeader(),

            const Divider(color: ColorManager.border, height: AppSize.s1),

            // ── Navigation items ─────────────────────────────────────────────
            Expanded(
              child: ListView.separated(
                padding: EdgeInsets.symmetric(vertical: AppPadding.p8.h),
                physics: const BouncingScrollPhysics(),
                itemCount: _getDrawerItems(context).length,
                separatorBuilder: (BuildContext context, int index) {
                  if (index == 5) {
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppPadding.p16.w,
                        vertical: AppPadding.p8.h,
                      ),
                      child: const Divider(
                        color: ColorManager.border,
                        height: AppSize.s1,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
                itemBuilder: (BuildContext context, int index) {
                  final _DrawerItemModel item = _getDrawerItems(context)[index];
                  return DrawerItem(
                    icon: item.icon,
                    label: item.label,
                    onTap: item.onTap,
                  );
                },
              ),
            ),

            // ── Footer branding ──────────────────────────────────────────────
            const DrawerFooter(),
          ],
        ),
      ),
    );
  }

  List<_DrawerItemModel> _getDrawerItems(BuildContext context) =>
      <_DrawerItemModel>[
        _DrawerItemModel(
          icon: IconAssets.home,
          label: AppStrings.home,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            if (GoRouterState.of(context).uri.path != Routes.homeRoute) {
              context.go(Routes.homeRoute);
            } else {
              const SwitchHomeTabNotification(0).dispatch(context);
            }
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.mic,
          label: AppStrings.assistantTitle,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.assistantRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.receiptText,
          label: AppStrings.transactions,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.transactionsRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.users,
          label: AppStrings.contacts,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.customersRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.walletCards,
          label: AppStrings.installments,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.installmentsRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.chartNetwork,
          label: AppStrings.analytics,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.analyticsRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.mic,
          label: AppStrings.voiceNotesTitle,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.voiceNotesListRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.user,
          label: AppStrings.profile,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.profileRoute);
          },
        ),
        _DrawerItemModel(
          icon: IconAssets.bell,
          label: AppStrings.notifications,
          onTap: () {
            Scaffold.of(context).closeDrawer();
            context.push(Routes.notificationsRoute);
          },
        ),
      ];
}

class _DrawerItemModel {
  final String icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerItemModel({
    required this.icon,
    required this.label,
    required this.onTap,
  });
}
