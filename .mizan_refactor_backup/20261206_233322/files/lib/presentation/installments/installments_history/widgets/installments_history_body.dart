import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/domain/model/installments_history_model.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_cubit.dart';
import 'package:mizan/presentation/installments/installments_history/installments_history_state.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/installment_timeline_card.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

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
            const _InstallmentsHistoryEmptySliver()
          else ...<Widget>[
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 8.h),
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
                  padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 32.h),
                  child: Column(
                    children: <Widget>[
                      if (state.hasMore)
                        SizedBox(
                          width: double.infinity,
                          height: 60.h,
                          child: OutlinedButton(
                            onPressed: state.isLoadingMore
                                ? null
                                : () => context
                                      .read<InstallmentsHistoryCubit>()
                                      .loadMoreInstallments(),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: ColorManager.primary,
                                width: 1.0,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r12.r,
                                ),
                              ),
                            ),
                            child: state.isLoadingMore
                                ? SizedBox(
                                    width: 20.r,
                                    height: 20.r,
                                    child: const CircularProgressIndicator(
                                      strokeWidth: 2,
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
                        SizedBox(height: 8.h),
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
              SliverToBoxAdapter(child: SizedBox(height: 24.h)),
          ],
        ],
      ),
    );
  }
}

class _InstallmentsHistoryEmptySliver extends StatelessWidget {
  const _InstallmentsHistoryEmptySliver();

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 76.r,
                height: 76.r,
                decoration: const BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: SvgPicture.asset(
                    ImageAssets.illustrationEmpty,
                    width: 44.r,
                    height: 44.r,
                  ),
                ),
              ),
              SizedBox(height: 18.h),
              Text(
                AppStrings.noHistoryItems,
                textAlign: TextAlign.center,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
