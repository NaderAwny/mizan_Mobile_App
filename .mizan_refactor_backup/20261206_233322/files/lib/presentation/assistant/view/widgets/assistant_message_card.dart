import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/domain/model/assistant_model.dart';
import 'package:mizan/presentation/assistant/ux/comparison.dart';
import 'package:mizan/presentation/assistant/ux/count_up_number.dart';
import 'package:mizan/presentation/assistant/ux/suggestions.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_message_sections.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_orb.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AssistantMessageCard — Displays assistant replies, animated count-up numbers,
/// comparison chips, formatted lists, confirmation receipts, and dynamic suggestions.
/// ─────────────────────────────────────────────────────────────────────────────
class AssistantMessageCard extends StatelessWidget {
  static final intl.DateFormat _timeFormat = intl.DateFormat('hh:mm a', 'ar');

  final ChatMessage message;
  final bool isActionExpired;
  final bool isExecutingAction;
  final bool isLastMessage;
  final String? lastUserText;
  final bool isAnimated;
  final VoidCallback? onAnimated;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final ValueChanged<String>? onOptionSelected;
  final ValueChanged<Suggestion>? onSuggestionTap;
  final Future<double?> Function(ComparisonSource source, bool isPurchases)?
  onFetchComparison;

  const AssistantMessageCard({
    super.key,
    required this.message,
    this.isActionExpired = false,
    this.isExecutingAction = false,
    this.isLastMessage = false,
    this.lastUserText,
    this.isAnimated = false,
    this.onAnimated,
    this.onConfirm,
    this.onCancel,
    this.onOptionSelected,
    this.onSuggestionTap,
    this.onFetchComparison,
  });

  @override
  Widget build(BuildContext context) {
    final bool hasMetric = _hasMetric(message.payload);

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Container(
        margin: EdgeInsets.only(top: 6.h, bottom: 8.h, right: 48.w, left: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Header with mini orb & title
            Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                AssistantOrb(
                  size: OrbSize.small,
                  state: message.type == AssistantReplyType.success
                      ? OrbState.success
                      : OrbState.idle,
                  diameter: 22.r,
                ),
                SizedBox(width: 8.w),
                Text(
                  "يا ميزان",
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s12,
                  ),
                ),
                SizedBox(width: 8.w),
                Text(
                  _timeFormat.format(message.timestamp),
                  style: getRegularStyle(
                    color: ColorManager.textTertiary,
                    fontSize: FontSize.s10,
                  ),
                ),
              ],
            ),
            SizedBox(height: 6.h),

            // Feature 2: Big count-up number + comparison chip if metric is present
            if (hasMetric) ...<Widget>[
              _MetricSummaryCard(
                payload: message.payload as Map<String, dynamic>,
                isAnimated: isAnimated,
                onAnimated: onAnimated,
                onFetchComparison: onFetchComparison,
              ),
              SizedBox(height: 6.h),
            ],

            // Main message text bubble
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                color: ColorManager.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppRadius.r4.r),
                  topRight: Radius.circular(AppRadius.r18.r),
                  bottomLeft: Radius.circular(AppRadius.r18.r),
                  bottomRight: Radius.circular(AppRadius.r18.r),
                ),
                border: Border.all(color: ColorManager.border),
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                message.text,
                style: getMediumStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s13,
                ),
              ),
            ),

            // If payload contains items list (e.g. debts, installments, transactions)
            if (_hasPayloadItems(message.payload)) ...<Widget>[
              SizedBox(height: 8.h),
              AssistantPayloadItemsList(items: _extractItems(message.payload)),
            ],

            // If message has pendingAction -> Confirmation Receipt Card
            if (message.pendingAction != null) ...<Widget>[
              SizedBox(height: 8.h),
              AssistantConfirmationCard(
                action: message.pendingAction!,
                isActionExpired: isActionExpired,
                isExecutingAction: isExecutingAction,
                onConfirm: onConfirm,
                onCancel: onCancel,
              ),
            ],

            // If message has quick options (from clarification/question)
            if (message.options.isNotEmpty) ...<Widget>[
              SizedBox(height: 8.h),
              Wrap(
                spacing: 8.w,
                runSpacing: 6.h,
                children: message.options.map((String opt) {
                  return ActionChip(
                    label: Text(
                      opt,
                      style: getMediumStyle(
                        color: ColorManager.primary,
                        fontSize: FontSize.s12,
                      ),
                    ),
                    backgroundColor: ColorManager.lightPrimary,
                    side: BorderSide(
                      color: ColorManager.primary.withValues(alpha: 0.4),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r16.r),
                    ),
                    onPressed: () => onOptionSelected?.call(opt),
                  );
                }).toList(),
              ),
            ],

            // Feature 3: Dynamic context-aware suggestions (only on latest assistant reply)
            if (isLastMessage) ...<Widget>[
              AssistantSuggestionsRow(
                messageType: message.type,
                payload: message.payload,
                lastUserText: lastUserText,
                onSuggestionTap: onSuggestionTap,
              ),
            ],
          ],
        ),
      ),
    );
  }

  bool _hasMetric(dynamic payload) {
    if (payload is Map<String, dynamic>) {
      return payload.containsKey('metric');
    }
    return false;
  }

  bool _hasPayloadItems(dynamic payload) {
    if (payload is Map<String, dynamic>) {
      final dynamic items = payload['items'];
      return items is List && items.isNotEmpty;
    }
    return false;
  }

  List<dynamic> _extractItems(dynamic payload) {
    if (payload is Map<String, dynamic>) {
      final dynamic items = payload['items'];
      if (items is List) return items;
    }
    return <dynamic>[];
  }
}

/// ─────────────────────────────────────────────────────────────────────────────
/// _MetricSummaryCard — Displays big animated count-up numbers and comparison chips
/// ─────────────────────────────────────────────────────────────────────────────
class _MetricSummaryCard extends StatefulWidget {
  final Map<String, dynamic> payload;
  final bool isAnimated;
  final VoidCallback? onAnimated;
  final Future<double?> Function(ComparisonSource source, bool isPurchases)?
  onFetchComparison;

  const _MetricSummaryCard({
    required this.payload,
    required this.isAnimated,
    this.onAnimated,
    this.onFetchComparison,
  });

  @override
  State<_MetricSummaryCard> createState() => _MetricSummaryCardState();
}

class _MetricSummaryCardState extends State<_MetricSummaryCard> {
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
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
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
            SizedBox(height: 2.h),
          ],

          if (metric == 'both') ...<Widget>[
            // Sales line
            Text(
              "المبيعات",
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
            SizedBox(height: 8.h),
            // Purchases line
            Text(
              "المشتريات",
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
