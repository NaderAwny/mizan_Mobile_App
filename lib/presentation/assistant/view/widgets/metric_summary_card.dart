import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/presentation/assistant/ux/comparison.dart';
import 'package:mizan/presentation/assistant/ux/count_up_number.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// _MetricSummaryCard — Displays big animated count-up numbers and comparison chips
/// ─────────────────────────────────────────────────────────────────────────────
class MetricSummaryCard extends StatefulWidget {
  final Map<String, dynamic> payload;
  final bool isAnimated;
  final VoidCallback? onAnimated;
  final Future<double?> Function(ComparisonSource source, bool isPurchases)?
  onFetchComparison;

  const MetricSummaryCard({
    super.key,
    required this.payload,
    required this.isAnimated,
    this.onAnimated,
    this.onFetchComparison,
  });

  @override
  State<MetricSummaryCard> createState() => _MetricSummaryCardState();
}

class _MetricSummaryCardState extends State<MetricSummaryCard> {
  static final intl.NumberFormat _decimalFormat =
      intl.NumberFormat.decimalPattern('en');

  late final ValueNotifier<bool> _showComparisonNotifier;
  final ValueNotifier<ComparisonChipData?> _comparisonDataNotifier =
      ValueNotifier<ComparisonChipData?>(null);

  @override
  void initState() {
    super.initState();
    _showComparisonNotifier = ValueNotifier<bool>(widget.isAnimated);
    _loadComparison();
  }

  @override
  void dispose() {
    _showComparisonNotifier.dispose();
    _comparisonDataNotifier.dispose();
    super.dispose();
  }

  Future<void> _loadComparison() async {
    final Future<double?> Function(ComparisonSource source, bool isPurchases)?
    fetcher = widget.onFetchComparison;
    if (fetcher == null) return;

    final DateTime now = DateTime.now();
    if (!isEgyptTimezone(now)) return;

    final String period = widget.payload['period']?.toString() ?? '';
    final String metric = widget.payload['metric']?.toString() ?? 'sales';
    final bool isPurchases = metric == 'purchases';

    final ComparisonSource? source = comparisonSourceFor(period, now);
    if (source == null) return;

    final double? previous = await fetcher(source, isPurchases);

    if (previous == null || !mounted) return;

    final double current = isPurchases
        ? ((widget.payload['totalPurchases'] as num?)?.toDouble() ?? 0.0)
        : ((widget.payload['totalSales'] as num?)?.toDouble() ?? 0.0);

    final ComparisonChipData? chip = buildComparison(
      period: period,
      isPurchases: isPurchases,
      current: current,
      previous: previous,
      format: (double v) => _decimalFormat.format(v.round()),
    );

    if (mounted && chip != null) {
      _comparisonDataNotifier.value = chip;
    }
  }

  @override
  Widget build(BuildContext context) {
    final String metric = widget.payload['metric']?.toString() ?? 'sales';
    final String? label = widget.payload['label']?.toString();
    final num totalSales = widget.payload['totalSales'] as num? ?? 0;
    final num totalPurchases = widget.payload['totalPurchases'] as num? ?? 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p12.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (label != null) ...<Widget>[
            Text(
              label,
              style: getMediumStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s12,
              ),
            ),
            SizedBox(height: AppSize.s2.h),
          ],

          if (metric == 'both') ...<Widget>[
            // Sales line
            Text(
              AppStrings.sales,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s11,
              ),
            ),
            CountUpNumber(
              value: totalSales,
              animate: !widget.isAnimated,
              onDone: () {
                widget.onAnimated?.call();
                if (mounted) _showComparisonNotifier.value = true;
              },
              style: getBoldStyle(
                color: ColorManager.primary,
                fontSize: FontSize.s24,
              ),
            ),
            SizedBox(height: AppSize.s8.h),
            // Purchases line
            Text(
              AppStrings.purchases,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s11,
              ),
            ),
            CountUpNumber(
              value: totalPurchases,
              animate: !widget.isAnimated,
              onDone: () {},
              style: getBoldStyle(
                color: ColorManager.primary,
                fontSize: FontSize.s24,
              ),
            ),
          ] else ...<Widget>[
            CountUpNumber(
              value: metric == 'purchases' ? totalPurchases : totalSales,
              animate: !widget.isAnimated,
              onDone: () {
                widget.onAnimated?.call();
                if (mounted) _showComparisonNotifier.value = true;
              },
              style: getBoldStyle(
                color: ColorManager.primary,
                fontSize: FontSize.s26,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
