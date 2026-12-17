import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/presentation/assistant/ux/suggestions.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class AssistantSuggestionsRow extends StatelessWidget {
  final AssistantReplyType messageType;
  final dynamic payload;
  final String? lastUserText;
  final ValueChanged<Suggestion>? onSuggestionTap;

  const AssistantSuggestionsRow({
    super.key,
    required this.messageType,
    required this.payload,
    this.lastUserText,
    this.onSuggestionTap,
  });

  @override
  Widget build(BuildContext context) {
    final List<Suggestion> suggestions = suggestionsFor(
      type: messageType.name,
      data: payload,
      lastUserText: lastUserText,
    );

    if (suggestions.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.only(top: AppPadding.p10.h),
      child: SuggestionRow(
        items: suggestions,
        onTap: (Suggestion s) => onSuggestionTap?.call(s),
        chipBuilder: (String label, VoidCallback onTap) {
          return ActionChip(
            label: Text(
              label,
              style: getMediumStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s12,
              ),
            ),
            backgroundColor: ColorManager.surface,
            elevation: 0,
            side: const BorderSide(color: ColorManager.border),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r20.r),
            ),
            onPressed: onTap,
          );
        },
      ),
    );
  }
}

class AssistantPayloadItemsList extends StatelessWidget {
  static final intl.DateFormat _dateFormat = intl.DateFormat(
    'd MMMM yyyy',
    'ar',
  );

  final List<dynamic> items;

  const AssistantPayloadItemsList({super.key, required this.items});

  String _formatDate(String isoStr) {
    try {
      final DateTime dt = DateTime.parse(isoStr);
      return _dateFormat.format(dt);
    } catch (_) {
      return isoStr.split('T').first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        children: items.take(5).map((dynamic raw) {
          if (raw is! Map<String, dynamic>) return const SizedBox.shrink();
          final String name =
              raw['contactName']?.toString() ??
              raw['partyName']?.toString() ??
              AppStrings.client;
          final dynamic amount = raw['amount'] ?? 0;
          final String? dueDateStr = raw['dueDate']?.toString();

          return Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p10.h,
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: ColorManager.border.withValues(alpha: 0.5),
                ),
              ),
            ),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  radius: AppRadius.r16.r,
                  backgroundColor: ColorManager.lightSecondary,
                  child: Text(
                    name.isNotEmpty
                        ? name[0]
                        : AppStrings.assistantMessageSectionsText1,
                    style: getBoldStyle(
                      color: ColorManager.darkSecondary,
                      fontSize: FontSize.s12,
                    ),
                  ),
                ),
                SizedBox(width: AppSize.s10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        name,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                      if (dueDateStr != null) ...<Widget>[
                        Text(
                          AppStrings.assistantMessageSectionsText2(
                            _formatDate(dueDateStr),
                          ),
                          style: getRegularStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s10,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p8.w,
                    vertical: AppPadding.p4.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.lightPrimary,
                    borderRadius: BorderRadius.circular(AppRadius.r8.r),
                  ),
                  child: Text(
                    '$amount ج.م',
                    style: getBoldStyle(
                      color: ColorManager.primary,
                      fontSize: FontSize.s12,
                    ),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class AssistantConfirmationCard extends StatelessWidget {
  final AssistantPendingAction action;
  final bool isActionExpired;
  final bool isExecutingAction;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  const AssistantConfirmationCard({
    super.key,
    required this.action,
    required this.isActionExpired,
    required this.isExecutingAction,
    this.onConfirm,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final bool expired = isActionExpired || action.isExpired;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.p16.w),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(
          color: expired
              ? ColorManager.border
              : ColorManager.secondary.withValues(alpha: 0.6),
          width: AppSize.s1_2,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.secondary.withValues(alpha: 0.08),
            blurRadius: AppSize.s10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                Icons.assignment_turned_in_outlined,
                color: expired
                    ? ColorManager.textTertiary
                    : ColorManager.secondary,
                size: AppSize.s18.r,
              ),
              SizedBox(width: AppSize.s8.w),
              Text(
                AppStrings.assistantMessageSectionsText3,
                style: getBoldStyle(
                  color: expired
                      ? ColorManager.textSecondary
                      : ColorManager.textPrimary,
                  fontSize: FontSize.s13,
                ),
              ),
              const Spacer(),
              if (!expired && action.expiresAt != null)
                ConfirmationCountdown(expiresAt: action.expiresAt!)
              else if (expired)
                Text(
                  AppStrings.assistantMessageSectionsText4,
                  style: getBoldStyle(
                    color: ColorManager.error,
                    fontSize: FontSize.s11,
                  ),
                ),
            ],
          ),
          SizedBox(height: AppSize.s10.h),
          Text(
            action.summary,
            style: getRegularStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s13,
            ),
          ),
          SizedBox(height: AppSize.s14.h),
          if (!expired) ...<Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: ElevatedButton(
                    onPressed: isExecutingAction ? null : onConfirm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.success,
                      foregroundColor: ColorManager.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.r12.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: AppPadding.p10.h),
                    ),
                    child: isExecutingAction
                        ? SizedBox(
                            width: AppSize.s16.r,
                            height: AppSize.s16.r,
                            child: const CircularProgressIndicator(
                              strokeWidth: AppSize.s2,
                              color: ColorManager.white,
                            ),
                          )
                        : Text(
                            AppStrings.assistantMessageSectionsText5,
                            style: getBoldStyle(
                              color: ColorManager.white,
                              fontSize: FontSize.s13,
                            ),
                          ),
                  ),
                ),
                SizedBox(width: AppSize.s10.w),
                OutlinedButton(
                  onPressed: isExecutingAction ? null : onCancel,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ColorManager.error,
                    side: BorderSide(
                      color: ColorManager.error.withValues(alpha: 0.5),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: AppPadding.p10.h,
                      horizontal: AppPadding.p16.w,
                    ),
                  ),
                  child: Text(
                    AppStrings.cancel,
                    style: getBoldStyle(
                      color: ColorManager.error,
                      fontSize: FontSize.s13,
                    ),
                  ),
                ),
              ],
            ),
          ] else ...<Widget>[
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.p10.w,
                vertical: AppPadding.p6.h,
              ),
              decoration: BoxDecoration(
                color: ColorManager.surfaceVariant,
                borderRadius: BorderRadius.circular(AppRadius.r8.r),
              ),
              child: Text(
                AppStrings.assistantMessageSectionsText6,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s11,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class ConfirmationCountdown extends StatefulWidget {
  final DateTime expiresAt;

  const ConfirmationCountdown({super.key, required this.expiresAt});

  @override
  State<ConfirmationCountdown> createState() => _ConfirmationCountdownState();
}

class _ConfirmationCountdownState extends State<ConfirmationCountdown> {
  Timer? _timer;
  late final ValueNotifier<Duration> _remainingNotifier;

  @override
  void initState() {
    super.initState();
    _remainingNotifier = ValueNotifier<Duration>(
      widget.expiresAt.difference(DateTime.now()),
    );
    _timer = Timer.periodic(AppDuration.d1000, (Timer t) {
      final Duration diff = widget.expiresAt.difference(DateTime.now());
      if (diff <= Duration.zero) {
        _timer?.cancel();
        if (mounted) {
          _remainingNotifier.value = Duration.zero;
        }
      } else {
        if (mounted) {
          _remainingNotifier.value = diff;
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _remainingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p6.w,
        vertical: AppPadding.p2.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.lightSecondary,
        borderRadius: BorderRadius.circular(AppRadius.r8.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.timer_outlined,
            size: AppSize.s12.r,
            color: ColorManager.darkSecondary,
          ),
          SizedBox(width: AppSize.s4.w),
          ValueListenableBuilder<Duration>(
            valueListenable: _remainingNotifier,
            builder: (BuildContext context, Duration remaining, _) {
              final int minutes = remaining.inMinutes;
              final int seconds = remaining.inSeconds % 60;
              final String timeStr =
                  '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
              return Text(
                timeStr,
                style: getBoldStyle(
                  color: ColorManager.darkSecondary,
                  fontSize: FontSize.s11,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
