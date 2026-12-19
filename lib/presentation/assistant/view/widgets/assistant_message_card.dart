import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/presentation/assistant/ux/comparison.dart';
import 'package:mizan/presentation/assistant/ux/assistant_steps.dart';
import 'package:mizan/presentation/assistant/ux/suggestions.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_steps_card.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_message_sections.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_orb.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/assistant/view/widgets/metric_summary_card.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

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
        margin: EdgeInsets.only(
          top: AppMargin.m6.h,
          bottom: AppMargin.m8.h,
          right: AppMargin.m48.w,
          left: AppMargin.m16.w,
        ),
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
                  diameter: AppSize.s22.r,
                ),
                SizedBox(width: AppSize.s8.w),
                Text(
                  AppStrings.assistantTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s12,
                  ),
                ),
                SizedBox(width: AppSize.s8.w),
                Text(
                  _timeFormat.format(message.timestamp),
                  style: getRegularStyle(
                    color: ColorManager.textTertiary,
                    fontSize: FontSize.s10,
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSize.s6.h),

            // Feature 2: Big count-up number + comparison chip if metric is present
            if (hasMetric) ...<Widget>[
              MetricSummaryCard(
                payload: message.payload as Map<String, dynamic>,
                isAnimated: isAnimated,
                onAnimated: onAnimated,
                onFetchComparison: onFetchComparison,
              ),
              SizedBox(height: AppSize.s6.h),
            ],

            // Main message text bubble
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.p16.w,
                vertical: AppPadding.p12.h,
              ),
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
                    color: ColorManager.black.withValues(alpha: 0.03),
                    blurRadius: AppSize.s6,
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

            // Multi-task plan steps + missing question, when the server sends them
            if (!AssistantPlan.parse(message.payload).isEmpty) ...<Widget>[
              SizedBox(height: AppSize.s8.h),
              AssistantStepsCard(plan: AssistantPlan.parse(message.payload)),
            ],

            // If payload contains items list (e.g. debts, installments, transactions)
            if (_hasPayloadItems(message.payload)) ...<Widget>[
              SizedBox(height: AppSize.s8.h),
              AssistantPayloadItemsList(items: _extractItems(message.payload)),
            ],

            // If message has pendingAction -> Confirmation Receipt Card
            if (message.pendingAction != null) ...<Widget>[
              SizedBox(height: AppSize.s8.h),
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
              SizedBox(height: AppSize.s8.h),
              Wrap(
                spacing: AppSize.s8.w,
                runSpacing: AppSize.s6.h,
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
