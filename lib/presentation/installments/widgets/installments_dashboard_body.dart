import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/domain/model/installments_dashboard_model/installments_dashboard_model.dart';
import 'package:mizan/presentation/installments/installments_dashboard/installments_dashboard_cubit.dart';
import 'package:mizan/presentation/installments/widgets/active_plans_banner.dart';
import 'package:mizan/presentation/installments/widgets/installment_plan_card.dart';
import 'package:mizan/presentation/installments/widgets/installment_summary_grid.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class InstallmentsDashboardBody extends StatelessWidget {
  final InstallmentsDashboardModel? data;
  final VoidCallback onNavigateToHistory;

  const InstallmentsDashboardBody({
    super.key,
    required this.data,
    required this.onNavigateToHistory,
  });

  @override
  Widget build(BuildContext context) {
    final InstallmentsDashboardModel? dashboard = data;
    if (dashboard == null) {
      return const SizedBox.shrink();
    }

    return RefreshIndicator(
      color: ColorManager.primary,
      onRefresh: () =>
          context.read<InstallmentsDashboardCubit>().getInstallmentsDashboard(),
      child: CustomScrollView(
        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: <Widget>[
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              AppPadding.p16.w,
              AppPadding.p14.h,
              AppPadding.p16.w,
              0,
            ),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  InstallmentSummaryGrid(data: dashboard),
                  SizedBox(height: AppSize.s14.h),
                  ActivePlansBanner(
                    totalDebtsCount: dashboard.totalDebtsCount,
                    activeClientsCount: dashboard.plans.length,
                  ),
                  SizedBox(height: AppSize.s20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Text(
                        AppStrings.installmentPlansSection,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      InkWell(
                        onTap: onNavigateToHistory,
                        borderRadius: BorderRadius.circular(AppRadius.r6.r),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.p6.w,
                            vertical: AppPadding.p4.h,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Text(
                                AppStrings.viewFullHistory,
                                style: getBoldStyle(
                                  color: ColorManager.primary,
                                  fontSize: FontSize.s12,
                                ),
                              ),
                              SizedBox(width: AppSize.s4.w),
                              SvgPicture.asset(
                                IconAssets.chevronLeft,
                                width: AppSize.s12.r,
                                height: AppSize.s12.r,
                                colorFilter: const ColorFilter.mode(
                                  ColorManager.primary,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSize.s12.h),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w),
            sliver: SliverList.separated(
              itemCount: dashboard.plans.length,
              itemBuilder: (BuildContext context, int index) {
                final InstallmentPlanModel plan = dashboard.plans[index];
                return InstallmentPlanCard(
                  key: ValueKey<String>(plan.transactionId),
                  plan: plan,
                );
              },
              separatorBuilder: (_, _) => SizedBox(height: AppSize.s14.h),
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: AppSize.s32.h)),
        ],
      ),
    );
  }
}
