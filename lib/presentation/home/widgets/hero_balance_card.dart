import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/presentation/home/services/insights_service.dart';
import 'package:mizan/presentation/home/widgets/sparkline_widget.dart';
import 'package:mizan/presentation/resources/animation_manager.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/home/widgets/hero_insight_chip.dart';
import 'package:mizan/presentation/home/widgets/hero_metric_item.dart';

class HeroBalanceCard extends StatefulWidget {
  final double totalBalance;
  final double totalDebts;
  final double totalPayables;
  final String currency;
  final StatisticsPageModel? statistics;

  const HeroBalanceCard({
    super.key,
    this.totalBalance = 158420.50,
    this.totalDebts = 24500.00,
    this.totalPayables = 8200.00,
    this.currency = AppStrings.currencyEgp,
    this.statistics,
  });

  @override
  State<HeroBalanceCard> createState() => _HeroBalanceCardState();
}

class _HeroBalanceCardState extends State<HeroBalanceCard>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  final ValueNotifier<bool> _isBalanceVisibleNotifier = ValueNotifier<bool>(
    true,
  );
  final ValueNotifier<bool> _isPressedNotifier = ValueNotifier<bool>(false);

  // 1.1 Count-up Animation
  late final AnimationController _countUpController;
  late Animation<double> _countUpAnimation;

  // 1.2 Sparkline Animation & Data
  late final AnimationController _sparklineController;
  final InsightsService _insightsService = InsightsService();
  List<double> _sparklinePoints = const <double>[];

  // 1.3 Glow Pulse (copper glow, 3 cycles only)
  late final AnimationController _glowController;
  late final Animation<double> _glowAnimation;
  int _glowCycles = 0;
  DateTime? _lastPausedAt;

  // 1.4 Smart Insight Chip
  List<InsightItem> _insights = const <InsightItem>[];
  final ValueNotifier<int> _insightIndexNotifier = ValueNotifier<int>(0);
  Timer? _insightTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // 1.1 Count-up Controller (~900ms, easeOutCubic)
    _countUpController = AnimationController(
      vsync: this,
      duration: AppAnimation.countUpInitial,
    );
    _countUpAnimation = Tween<double>(begin: 0.0, end: widget.totalBalance)
        .animate(
          CurvedAnimation(
            parent: _countUpController,
            curve: AppAnimation.easeOutCubic,
          ),
        );
    _countUpController.forward();

    // 1.2 Sparkline Controller (~1000ms)
    _sparklineController = AnimationController(
      vsync: this,
      duration: AppAnimation.sparklineReveal,
    );
    _loadSparklineAndInsights();
    _sparklineController.forward();

    // 1.3 Glow Pulse (copper glow, 3 cycles only)
    _glowController = AnimationController(
      vsync: this,
      duration: AppAnimation.glowHalfCycle,
    );
    _glowAnimation =
        Tween<double>(
          begin: AppAnimation.heroGlowMinOpacity,
          end: AppAnimation.heroGlowMaxOpacity,
        ).animate(
          CurvedAnimation(
            parent: _glowController,
            curve: AppAnimation.easeInOut,
          ),
        );
    _glowController.addStatusListener((AnimationStatus status) {
      if (status == AnimationStatus.completed) {
        _glowController.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _glowCycles++;
        if (_glowCycles < AppAnimation.heroGlowMaxCycles && mounted) {
          _glowController.forward();
        }
      }
    });
    _glowController.forward();

    _startInsightTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context) &&
        _glowController.isAnimating) {
      _glowController.stop();
    }
  }

  void _loadSparklineAndInsights() {
    _sparklinePoints = _insightsService.calculateDailyCumulativeNet(
      widget.statistics,
    );
    _insights = _insightsService.generateInsights(widget.statistics);
  }

  void _startInsightTimer() {
    _insightTimer?.cancel();
    if (_insights.length > 1) {
      _insightTimer = Timer.periodic(AppAnimation.insightRotateInterval, (_) {
        if (mounted && _insights.length > 1) {
          _insightIndexNotifier.value =
              (_insightIndexNotifier.value + 1) % _insights.length;
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant HeroBalanceCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.totalBalance != widget.totalBalance) {
      // Re-animate from current value to new value (~300ms for updates)
      final double currentValue = _countUpAnimation.value;
      _countUpController.duration = AppAnimation.balanceUpdate;
      _countUpAnimation =
          Tween<double>(begin: currentValue, end: widget.totalBalance).animate(
            CurvedAnimation(
              parent: _countUpController,
              curve: AppAnimation.easeOutCubic,
            ),
          );
      _countUpController.forward(from: 0.0);
    }

    if (oldWidget.statistics != widget.statistics) {
      _loadSparklineAndInsights();
      _sparklineController.forward(from: 0.0);
      _startInsightTimer();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _lastPausedAt = DateTime.now();
      _glowController.stop();
    } else if (state == AppLifecycleState.resumed) {
      // Re-trigger glow if user returned after > 30 seconds
      if (_lastPausedAt != null &&
          DateTime.now().difference(_lastPausedAt!).inSeconds >= 30 &&
          mounted &&
          !MediaQuery.disableAnimationsOf(context)) {
        _glowCycles = 0;
        _glowController.forward(from: 0.0);
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _insightTimer?.cancel();
    _isBalanceVisibleNotifier.dispose();
    _isPressedNotifier.dispose();
    _insightIndexNotifier.dispose();
    _countUpController.dispose();
    _sparklineController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  void _toggleBalanceVisibility() {
    _isBalanceVisibleNotifier.value = !_isBalanceVisibleNotifier.value;
  }

  // Format amount with pure English digits (0-9) and comma separator
  String _formatAmount(double value) {
    final bool isNegative = value < 0;
    final double absVal = value.abs();
    final List<String> parts = absVal.toStringAsFixed(2).split('.');
    final String integerPart = parts[0];
    final String decimalPart = parts[1];

    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < integerPart.length; i++) {
      if (i > 0 && (integerPart.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(integerPart[i]);
    }
    final String formatted = "${buffer.toString()}.$decimalPart";
    return isNegative ? "- $formatted" : formatted;
  }

  void _handleCardTap() {
    HapticFeedback.lightImpact();
    final int insightIndex = _insightIndexNotifier.value;
    final InsightItem? activeInsight =
        _insights.isNotEmpty && insightIndex < _insights.length
        ? _insights[insightIndex]
        : null;
    Navigator.pushNamed(
      context,
      activeInsight?.route ?? Routes.analyticsRoute,
      arguments: activeInsight?.arguments,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool disableAnimations = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      label: AppStrings.heroBalanceCardText1,
      button: true,
      child: GestureDetector(
        onTapDown: (_) => _isPressedNotifier.value = true,
        onTapUp: (_) => _isPressedNotifier.value = false,
        onTapCancel: () => _isPressedNotifier.value = false,
        onTap: _handleCardTap,
        child: ValueListenableBuilder<bool>(
          valueListenable: _isPressedNotifier,
          builder: (BuildContext context, bool isPressed, Widget? child) {
            return AnimatedScale(
              scale: isPressed ? AppAnimation.tapScalePressed : 1.0,
              duration: AppAnimation.fastTap,
              curve: AppAnimation.easeInOut,
              child: child,
            );
          },
          child: RepaintBoundary(
            child: Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                // Static blurred copper glow behind card; only GPU opacity fades
                Positioned.fill(
                  child: disableAnimations
                      ? Opacity(
                          opacity: AppAnimation.heroGlowStaticOpacity,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppRadius.r20.r,
                              ),
                              boxShadow: const <BoxShadow>[
                                BoxShadow(
                                  color: ColorManager.primary,
                                  blurRadius: AppSize.s18,
                                  spreadRadius: AppSize.s1_5,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                          ),
                        )
                      : FadeTransition(
                          opacity: _glowAnimation,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                AppRadius.r20.r,
                              ),
                              boxShadow: const <BoxShadow>[
                                BoxShadow(
                                  color: ColorManager.primary,
                                  blurRadius: AppSize.s18,
                                  spreadRadius: AppSize.s1_5,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: ColorManager.primaryGradient,
                    borderRadius: BorderRadius.circular(AppRadius.r20.r),
                  ),
                  child: Stack(
                    children: <Widget>[
                      // Subtle decorative background circles
                      Positioned(
                        top: -AppSize.s30.r,
                        left: -AppSize.s20.r,
                        child: Container(
                          width: AppSize.s100.r,
                          height: AppSize.s100.r,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorManager.white.withAlpha(15),
                          ),
                        ),
                      ),

                      // 1.2 Sparkline Chart across the background
                      if (_sparklinePoints.length >= 2)
                        Positioned(
                          right: AppSize.s14.w,
                          left: AppSize.s60.w,
                          top: AppSize.s48.h,
                          height: AppSize.s40.h,
                          child: IgnorePointer(
                            child: RepaintBoundary(
                              child: AnimatedBuilder(
                                animation: _sparklineController,
                                builder: (BuildContext context, Widget? child) {
                                  return SparklineWidget(
                                    points: _sparklinePoints,
                                    progress: disableAnimations
                                        ? 1.0
                                        : _sparklineController.value,
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                      // Main Card Content - Compact & Responsive
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppPadding.p16.w,
                          vertical: AppPadding.p14.h,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            // Top Row: "إجمالي الرصيد" Pill + Trend Pill + Eye Button
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: <Widget>[
                                // Label Pill - Flexible so it shrinks on large text scale
                                Flexible(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: AppPadding.p10.w,
                                      vertical: AppPadding.p3_5.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: ColorManager.white.withAlpha(35),
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.r12.r,
                                      ),
                                      border: Border.all(
                                        color: ColorManager.white.withAlpha(30),
                                        width: AppSize.s1,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Flexible(
                                          child: Text(
                                            AppStrings.totalBalance,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: getBoldStyle(
                                              color: ColorManager.white,
                                              fontSize: FontSize.s10.sp,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: AppSize.s4.w),
                                        Text(
                                          AppStrings.egpSymbol,
                                          style: getMediumStyle(
                                            color: ColorManager.white.withAlpha(
                                              200,
                                            ),
                                            fontSize: FontSize.s9,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                SizedBox(width: AppSize.s8.w),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    // Eye button (independent hit target)
                                    GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: _toggleBalanceVisibility,
                                      child: Padding(
                                        padding: EdgeInsets.all(
                                          AppPadding.p4.r,
                                        ),
                                        child: ValueListenableBuilder<bool>(
                                          valueListenable:
                                              _isBalanceVisibleNotifier,
                                          builder:
                                              (
                                                BuildContext context,
                                                bool isVisible,
                                                _,
                                              ) {
                                                return Icon(
                                                  isVisible
                                                      ? Icons
                                                            .visibility_outlined
                                                      : Icons
                                                            .visibility_off_outlined,
                                                  color: ColorManager.white
                                                      .withAlpha(220),
                                                  size: AppSize.s18.r,
                                                );
                                              },
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),

                            SizedBox(height: AppSize.s10.h),

                            // Balance Number (FittedBox ensures zero overflow on any screen)
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: <Widget>[
                                  ValueListenableBuilder<bool>(
                                    valueListenable: _isBalanceVisibleNotifier,
                                    builder: (BuildContext context, bool isVisible, _) {
                                      if (!isVisible) {
                                        return Text(
                                          "••••••••",
                                          style:
                                              getBlackStyle(
                                                color: ColorManager.white,
                                                fontSize: FontSize.s24,
                                              ).copyWith(
                                                fontFeatures:
                                                    const <ui.FontFeature>[
                                                      ui.FontFeature.tabularFigures(),
                                                    ],
                                              ),
                                        );
                                      }
                                      return AnimatedBuilder(
                                        animation: _countUpController,
                                        builder: (BuildContext context, _) {
                                          final double displayedBalance =
                                              disableAnimations
                                              ? widget.totalBalance
                                              : _countUpAnimation.value;
                                          return Text(
                                            _formatAmount(displayedBalance),
                                            style:
                                                getBlackStyle(
                                                  color: ColorManager.white,
                                                  fontSize: FontSize.s24,
                                                ).copyWith(
                                                  fontFeatures:
                                                      const <ui.FontFeature>[
                                                        ui.FontFeature.tabularFigures(),
                                                      ],
                                                ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                  SizedBox(width: AppSize.s6.w),
                                  Text(
                                    widget.currency,
                                    style: getBoldStyle(
                                      color: ColorManager.white.withAlpha(220),
                                      fontSize: FontSize.s13,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // 1.4 Smart Insight Chip (glass pill)
                            if (_insights.isNotEmpty) ...<Widget>[
                              SizedBox(height: AppSize.s8.h),
                              ValueListenableBuilder<int>(
                                valueListenable: _insightIndexNotifier,
                                builder:
                                    (
                                      BuildContext context,
                                      int insightIndex,
                                      _,
                                    ) {
                                      return HeroInsightChip(
                                        insights: _insights,
                                        disableAnimations: disableAnimations,
                                        insightIndex: insightIndex,
                                      );
                                    },
                              ),
                            ],

                            SizedBox(height: AppSize.s10.h),

                            // Divider Line inside Card
                            Container(
                              width: double.infinity,
                              height: AppSize.s1,
                              color: ColorManager.white.withAlpha(30),
                            ),

                            SizedBox(height: AppSize.s10.h),

                            // Bottom Row: Debts (You receive) & Payables (You pay)
                            ValueListenableBuilder<bool>(
                              valueListenable: _isBalanceVisibleNotifier,
                              builder: (BuildContext context, bool isVisible, _) {
                                return Row(
                                  children: <Widget>[
                                    // Debts
                                    Expanded(
                                      child: HeroMetricItem(
                                        icon: IconAssets.arrowDownLeft,
                                        iconColor: ColorManager.cFFE2FDE6,
                                        iconBgColor: ColorManager.white
                                            .withAlpha(25),
                                        title: AppStrings.totalDebts,
                                        amount: isVisible
                                            ? "${_formatAmount(widget.totalDebts)} ${widget.currency}"
                                            : "••••••",
                                      ),
                                    ),

                                    // Vertical subtle separator
                                    Container(
                                      width: AppSize.s1,
                                      height: AppSize.s30.h,
                                      color: ColorManager.white.withAlpha(30),
                                      margin: EdgeInsets.symmetric(
                                        horizontal: AppMargin.m8.w,
                                      ),
                                    ),

                                    // Payables
                                    Expanded(
                                      child: HeroMetricItem(
                                        icon: IconAssets.arrowUpRight,
                                        iconColor: ColorManager.cFFFFD4C8,
                                        iconBgColor: ColorManager.white
                                            .withAlpha(25),
                                        title: AppStrings.totalPayables,
                                        amount: isVisible
                                            ? "${_formatAmount(widget.totalPayables)} ${widget.currency}"
                                            : "••••••",
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
