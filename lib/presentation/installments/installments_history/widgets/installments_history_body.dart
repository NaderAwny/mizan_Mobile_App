import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/installments_history_model/installments_history_model.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_cubit.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_state.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/installment_timeline_card.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/installments_history_empty_sliver.dart';

class InstallmentsHistoryBody extends StatelessWidget {
  final InstallmentsHistoryState state;

  const InstallmentsHistoryBody({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final List<InstallmentHistoryItemModel> items =
        state.data ?? const <InstallmentHistoryItemModel>[];

    return RefreshIndicator(
      color: ColorManager.primary,
      onRefresh: () =>
          context.read<InstallmentsHistoryCubit>().getInstallmentsHistory(),
      child: CustomScrollView(
        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        slivers: <Widget>[
          if (items.isEmpty)
            const InstallmentsHistoryEmptySliver()
          else ...<Widget>[
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppPadding.p16.w,
                AppPadding.p14.h,
                AppPadding.p16.w,
                AppPadding.p8.h,
              ),
              sliver: SliverList.builder(
                itemCount: items.length,
                itemBuilder: (BuildContext context, int index) {
                  final InstallmentHistoryItemModel item = items[index];
                  return InstallmentTimelineCard(
                    key: ValueKey<String>(item.installmentId),
                    item: item,
                    isFirst: index == 0,
                    isLast: index == items.length - 1,
                  );
                },
              ),
            ),
            if (state.hasMore || state.totalPages > 1)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    AppPadding.p16.w,
                    AppPadding.p8.h,
                    AppPadding.p16.w,
                    AppPadding.p32.h,
                  ),
                  child: Column(
                    children: <Widget>[
                      if (state.hasMore)
                        SizedBox(
                          width: double.infinity,
                          height: AppSize.s60.h,
                          child: OutlinedButton(
                            onPressed: state.isLoadingMore
                                ? null
                                : () => context
                                      .read<InstallmentsHistoryCubit>()
                                      .loadMoreInstallments(),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: ColorManager.primary,
                                width: AppSize.s1,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r12.r,
                                ),
                              ),
                            ),
                            child: state.isLoadingMore
                                ? SizedBox(
                                    width: AppSize.s20.r,
                                    height: AppSize.s20.r,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: AppSize.s2,
                                      color: ColorManager.primary,
                                    ),
                                  )
                                : Text(
                                    AppStrings.loadMore,
                                    style: getBoldStyle(
                                      color: ColorManager.primary,
                                      fontSize: FontSize.s13,
                                    ),
                                  ),
                          ),
                        ),
                      if (state.totalPages > 1) ...<Widget>[
                        SizedBox(height: AppSize.s8.h),
                        Text(
                          '${AppStrings.pagePrefix} ${state.currentPage} ${AppStrings.ofPages} ${state.totalPages}',
                          style: getRegularStyle(
                            color: ColorManager.textTertiary,
                            fontSize: FontSize.s11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              )
            else
              SliverToBoxAdapter(child: SizedBox(height: AppSize.s24.h)),
          ],
        ],
      ),
    );
  }
}
