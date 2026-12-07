import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/home/services/insights_service.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class HeroInsightChip extends StatelessWidget {
  final List<InsightItem> insights;
  final bool disableAnimations;
  final int insightIndex;

  const HeroInsightChip({
    super.key,
    required this.insights,
    required this.disableAnimations,
    required this.insightIndex,
  });

  @override
  Widget build(BuildContext context) {
    if (insights.isEmpty) return const SizedBox.shrink();
    final InsightItem current = insights[insightIndex % insights.length];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p10.w,
        vertical: AppPadding.p4.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(AppRadius.r12.r),
        border: Border.all(
          color: ColorManager.white.withValues(alpha: 0.22),
          width: AppSize.s0_8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Flexible(
            child: disableAnimations
                ? Text(
                    current.text,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getMediumStyle(
                      color: ColorManager.white,
                      fontSize: FontSize.s10,
                    ),
                  )
                : AnimatedSwitcher(
                    duration: AppAnimation.insightSwitch,
                    transitionBuilder:
                        (Widget child, Animation<double> animation) {
                          final Animation<Offset> inAnimation = Tween<Offset>(
                            begin: const Offset(0.08, 0.0),
                            end: Offset.zero,
                          ).animate(animation);
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: inAnimation,
                              child: child,
                            ),
                          );
                        },
                    child: Text(
                      current.text,
                      key: ValueKey<int>(insightIndex),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getMediumStyle(
                        color: ColorManager.white,
                        fontSize: FontSize.s10,
                      ),
                    ),
                  ),
          ),
          SizedBox(width: AppSize.s4.w),
          Icon(
            Icons.chevron_left_rounded,
            size: AppSize.s14.r,
            color: ColorManager.white.withValues(alpha: 0.8),
          ),
        ],
      ),
    );
  }
}
