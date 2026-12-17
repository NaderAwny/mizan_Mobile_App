import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mizan/app/services/notification_text_builder.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/reminders/reminders_cubit/reminders_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:url_launcher/url_launcher.dart';

class ReminderQueueCard extends StatelessWidget {
  final ReminderQueueItem item;
  final bool isProcessing;

  const ReminderQueueCard({
    super.key,
    required this.item,
    this.isProcessing = false,
  });

  static final NumberFormat _amountFormat = NumberFormat('#,##0.##');

  String get _dueLabel {
    if (item.daysOverdue > 0) {
      return 'متأخر ${NotificationTextBuilder.daysLabel(item.daysOverdue)}';
    }
    final DateTime? due = DateTime.tryParse(item.dueDate);
    if (due == null) return AppStrings.remindersDueUnknown;
    final DateTime today = DateTime.now();
    final bool isToday =
        due.year == today.year && due.month == today.month && due.day == today.day;
    if (isToday) return AppStrings.remindersDueToday;
    return '${AppStrings.remindersDueOn} ${DateFormat('d/M/yyyy').format(due)}';
  }

  Uri? get _whatsAppUri {
    if (item.whatsAppUrl.isNotEmpty) {
      return Uri.tryParse(item.whatsAppUrl);
    }
    final String digits = item.phoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return null;
    // نص الرسالة من الباك إند كما هو؛ البديل المحلي بس لو وصل فاضي.
    final String messageText = item.messageText.trim().isNotEmpty
        ? item.messageText
        : NotificationTextBuilder.whatsAppReminderFallback(
            contactName: item.contactName,
            amount: item.amount,
            daysOverdue: item.daysOverdue,
            dueDate: DateTime.tryParse(item.dueDate),
          );
    return Uri.parse(
      'https://wa.me/$digits?text=${Uri.encodeComponent(messageText)}',
    );
  }

  Future<void> _sendWhatsApp(BuildContext context) async {
    final Uri? uri = _whatsAppUri;
    bool opened = false;
    if (uri != null) {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
    if (!context.mounted) return;
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.remindersOpenWhatsAppFailed)),
      );
      return;
    }

    // بعد الرجوع من واتساب نسأل: اتبعتت؟
    final bool? sent = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            backgroundColor: ColorManager.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.r16.r),
            ),
            title: Text(
              AppStrings.remindersSentQuestion,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s16,
              ),
            ),
            content: Text(
              item.contactName,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s14,
              ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(
                  AppStrings.remindersSentNo,
                  style: getSemiBoldStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: Text(
                  AppStrings.remindersSentYes,
                  style: getSemiBoldStyle(
                    color: ColorManager.brandGreen,
                    fontSize: FontSize.s14,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (!context.mounted) return;
    if (sent == true) {
      await context.read<RemindersCubit>().markSent(item.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isOverdue = item.daysOverdue > 0;
    return Padding(
      padding: EdgeInsets.only(bottom: AppPadding.p10.h),
      child: Container(
        padding: EdgeInsets.all(AppPadding.p14.r),
        decoration: BoxDecoration(
          color: ColorManager.surface,
          borderRadius: BorderRadius.circular(AppRadius.r14.r),
          border: Border.all(
            color: isOverdue
                ? ColorManager.error.withAlpha(80)
                : ColorManager.border,
            width: AppSize.s1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: AppSize.s40.r,
                  height: AppSize.s40.r,
                  decoration: const BoxDecoration(
                    color: ColorManager.lightPrimary,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.chat_rounded,
                    color: ColorManager.brandGreen,
                    size: AppSize.s20.r,
                  ),
                ),
                SizedBox(width: AppSize.s12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        item.contactName,
                        style: getBoldStyle(
                          color: ColorManager.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: AppSize.s2.h),
                      Text(
                        _dueLabel,
                        style: getRegularStyle(
                          color: isOverdue
                              ? ColorManager.error
                              : ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${_amountFormat.format(item.amount)} ${AppStrings.currencyEgp}',
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s14,
                  ),
                ),
              ],
            ),
            if (!item.whatsAppOptIn) ...<Widget>[
              SizedBox(height: AppSize.s8.h),
              Text(
                AppStrings.remindersNoOptIn,
                style: getRegularStyle(
                  color: ColorManager.error,
                  fontSize: FontSize.s11,
                ),
              ),
            ],
            SizedBox(height: AppSize.s12.h),
            Row(
              children: <Widget>[
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: isProcessing
                        ? null
                        : () => _sendWhatsApp(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.brandGreen,
                      foregroundColor: ColorManager.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.r12.r),
                      ),
                      padding: EdgeInsets.symmetric(
                        vertical: AppPadding.p12.h,
                      ),
                    ),
                    icon: Icon(Icons.send_rounded, size: AppSize.s16.r),
                    label: Text(
                      AppStrings.remindersSendWhatsApp,
                      style: getSemiBoldStyle(
                        color: ColorManager.white,
                        fontSize: FontSize.s14,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: AppSize.s8.w),
                OutlinedButton(
                  onPressed: isProcessing
                      ? null
                      : () => context.read<RemindersCubit>().skip(item.id),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ColorManager.textSecondary,
                    side: const BorderSide(color: ColorManager.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.p16.w,
                      vertical: AppPadding.p12.h,
                    ),
                  ),
                  child: Text(
                    AppStrings.remindersSkip,
                    style: getSemiBoldStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
