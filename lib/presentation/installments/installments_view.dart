// ─────────────────────────────────────────────────────────────
// InstallmentsView — Installments & Debts Tracking Dashboard
// Mizan Design System — Figma Node #3:300 compliant
// ─────────────────────────────────────────────────────────────

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/home/home_view.dart';
import 'package:mizan/presentation/installments/installments_dashboard/installments_dashboard_cubit.dart';
import 'package:mizan/presentation/installments/installments_dashboard/installments_dashboard_state.dart';
import 'package:mizan/presentation/installments/widgets/installments_dashboard_body.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class InstallmentsView extends StatelessWidget {
  const InstallmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<InstallmentsDashboardCubit>(
      create: (_) =>
          getIt<InstallmentsDashboardCubit>()..getInstallmentsDashboard(),
      child: const _InstallmentsDashboardScreen(),
    );
  }
}

class _InstallmentsDashboardScreen extends StatefulWidget {
  const _InstallmentsDashboardScreen();

  @override
  State<_InstallmentsDashboardScreen> createState() =>
      _InstallmentsDashboardScreenState();
}

class _InstallmentsDashboardScreenState
    extends State<_InstallmentsDashboardScreen> {
  StreamSubscription<void>? _refreshSubscription;

  @override
  void initState() {
    super.initState();
    // تحصيل/بيع بالأجل/دفتر/مساعد: الأقساط تتحدث لحظياً.
    _refreshSubscription = getIt<DataRefreshManager>()
        .onChangedDebounced(DataDomain.installments)
        .listen((_) {
      if (mounted) {
        context
            .read<InstallmentsDashboardCubit>()
            .getInstallmentsDashboard();
      }
    });
  }

  @override
  void dispose() {
    _refreshSubscription?.cancel();
    super.dispose();
  }

  void _handleBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
      return;
    }
    const SwitchHomeTabNotification(0).dispatch(context);
  }

  void _navigateToHistory(BuildContext context) {
    context.push(Routes.installmentsHistoryRoute).then((_) {
      if (context.mounted) {
        context.read<InstallmentsDashboardCubit>().getInstallmentsDashboard();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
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
                border: Border.all(
                  color: ColorManager.border,
                  width: AppSize.s1,
                ),
              ),
              child: IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: ColorManager.textPrimary,
                  size: AppSize.s16.r,
                ),
                onPressed: () => _handleBack(context),
              ),
            ),
          ),
          title: Text(
            AppStrings.installmentsDashboardTitle,
            style: getBoldStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s16,
            ),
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
                  icon: SvgPicture.asset(
                    IconAssets.receiptText,
                    width: AppSize.s18.r,
                    height: AppSize.s18.r,
                    colorFilter: const ColorFilter.mode(
                      ColorManager.textPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                  tooltip: AppStrings.installmentsHistoryTitle,
                  onPressed: () => _navigateToHistory(context),
                ),
              ),
            ),
          ],
        ),
        body:
            BlocBuilder<InstallmentsDashboardCubit, InstallmentsDashboardState>(
              buildWhen:
                  (
                    InstallmentsDashboardState prev,
                    InstallmentsDashboardState curr,
                  ) =>
                      prev.flowState != curr.flowState ||
                      prev.data != curr.data,
              builder:
                  (BuildContext context, InstallmentsDashboardState state) {
                    final Widget content = InstallmentsDashboardBody(
                      data: state.data,
                      onNavigateToHistory: () => _navigateToHistory(context),
                    );
                    return state.flowState?.renderFullScreen(
                          context,
                          content: content,
                          onRetry: () => context
                              .read<InstallmentsDashboardCubit>()
                              .getInstallmentsDashboard(),
                        ) ??
                        content;
                  },
            ),
      ),
    );
  }
}
