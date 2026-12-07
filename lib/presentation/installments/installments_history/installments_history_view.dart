// ─────────────────────────────────────────────────────────────
// InstallmentsHistoryView — Installments Timeline & History
// Mizan Design System — Figma Node #2303:4184 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_cubit.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_state.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/installment_history_filter_tabs.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/installments_history_body.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class InstallmentsHistoryView extends StatelessWidget {
  const InstallmentsHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<InstallmentsHistoryCubit>(
      create: (_) =>
          getIt<InstallmentsHistoryCubit>()..getInstallmentsHistory(),
      child: const _InstallmentsHistoryScreen(),
    );
  }
}

class _InstallmentsHistoryScreen extends StatelessWidget {
  const _InstallmentsHistoryScreen();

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
                onPressed: () => context.popOrGo(Routes.homeRoute),
              ),
            ),
          ),
          title: Column(
            children: <Widget>[
              Text(
                AppStrings.installmentsHistoryTitle,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s16,
                ),
              ),
              SizedBox(height: AppSize.s2.h),
              Text(
                AppStrings.installmentsHistorySubtitle,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s11,
                ),
              ),
            ],
          ),
        ),
        body: Column(
          children: <Widget>[
            // ── Pinned Horizontal Filters ──
            Container(
              color: ColorManager.surface,
              padding: EdgeInsets.fromLTRB(
                AppPadding.p16.w,
                AppPadding.p8.h,
                AppPadding.p16.w,
                AppPadding.p12.h,
              ),
              child: Column(
                children: <Widget>[
                  BlocSelector<
                    InstallmentsHistoryCubit,
                    InstallmentsHistoryState,
                    String
                  >(
                    selector: (InstallmentsHistoryState s) => s.status,
                    builder: (BuildContext context, String status) {
                      return InstallmentHistoryFilterTabs(
                        selectedStatus: status,
                        onStatusSelected: (String status) {
                          context
                              .read<InstallmentsHistoryCubit>()
                              .changeStatusFilter(status);
                        },
                      );
                    },
                  ),
                  SizedBox(height: AppSize.s10.h),
                  // Count & Date Header Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      BlocSelector<
                        InstallmentsHistoryCubit,
                        InstallmentsHistoryState,
                        int
                      >(
                        selector: (InstallmentsHistoryState s) => s.totalCount,
                        builder: (BuildContext context, int totalCount) {
                          return Text(
                            '$totalCount ${AppStrings.installmentsCountSuffix}',
                            style: getBoldStyle(
                              color: ColorManager.textPrimary,
                              fontSize: FontSize.s12,
                            ),
                          );
                        },
                      ),
                      Text(
                        '${AppStrings.untilDate} ${InstallmentFormatters.getTodayFormatted()}',
                        style: getRegularStyle(
                          color: ColorManager.textTertiary,
                          fontSize: FontSize.s11,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Divider(color: ColorManager.border, height: AppSize.s1.h),

            // ── Main Timeline List with State Renderer ──
            Expanded(
              child:
                  BlocBuilder<
                    InstallmentsHistoryCubit,
                    InstallmentsHistoryState
                  >(
                    buildWhen:
                        (
                          InstallmentsHistoryState prev,
                          InstallmentsHistoryState curr,
                        ) =>
                            prev.flowState != curr.flowState ||
                            prev.data != curr.data ||
                            prev.isLoadingMore != curr.isLoadingMore ||
                            prev.hasMore != curr.hasMore,
                    builder:
                        (BuildContext context, InstallmentsHistoryState state) {
                          final Widget content = InstallmentsHistoryBody(
                            state: state,
                          );
                          return state.flowState?.renderFullScreen(
                                context,
                                content: content,
                                onRetry: () => context
                                    .read<InstallmentsHistoryCubit>()
                                    .getInstallmentsHistory(),
                              ) ??
                              content;
                        },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
