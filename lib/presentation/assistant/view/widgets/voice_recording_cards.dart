import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/services/domain_text_normalizer.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class VoiceListeningCard extends StatelessWidget {
  final String partialText;
  final VoidCallback onCancel;

  const VoiceListeningCard({
    super.key,
    required this.partialText,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p14.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r24.r),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withValues(alpha: 0.12),
            blurRadius: AppSize.s16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: AppSize.s12.r,
                height: AppSize.s12.r,
                decoration: const BoxDecoration(
                  color: ColorManager.error,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: AppSize.s8.w),
              Text(
                AppStrings.assistantUiSignalsText1,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s13,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onCancel,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p10.w,
                    vertical: AppPadding.p4.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorManager.lightError,
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(
                        Icons.close_rounded,
                        size: AppSize.s14.r,
                        color: ColorManager.error,
                      ),
                      SizedBox(width: AppSize.s4.w),
                      Text(
                        AppStrings.cancel,
                        style: getBoldStyle(
                          color: ColorManager.error,
                          fontSize: FontSize.s11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s12.h),
          Container(
            width: double.infinity,
            constraints: BoxConstraints(minHeight: AppSize.s52.h),
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p14.w,
              vertical: AppPadding.p10.h,
            ),
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
            ),
            child: AnimatedSwitcher(
              duration: AppDuration.d150,
              child: Text(
                partialText.isEmpty
                    ? AppStrings.voiceRecordingCardsText1
                    : partialText,
                key: ValueKey<String>(partialText),
                style: getMediumStyle(
                  color: partialText.isEmpty
                      ? ColorManager.textTertiary
                      : ColorManager.textPrimary,
                  fontSize: FontSize.s14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VoiceReviewingCard extends StatelessWidget {
  final TextEditingController editController;
  final FocusNode editFocusNode;
  final DomainTextNormalizer normalizer;
  final List<String> knownCustomers;
  final VoidCallback onCancel;
  final ValueChanged<String>? onSend;
  final VoidCallback? onAppend;
  final VoidCallback? onReRecord;
  final ValueChanged<String>? onTextEdited;

  const VoiceReviewingCard({
    super.key,
    required this.editController,
    required this.editFocusNode,
    required this.normalizer,
    required this.knownCustomers,
    required this.onCancel,
    this.onSend,
    this.onAppend,
    this.onReRecord,
    this.onTextEdited,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p14.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r24.r),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: ColorManager.black.withValues(alpha: 0.12),
            blurRadius: AppSize.s16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                Icons.edit_note_rounded,
                color: ColorManager.primary,
                size: AppSize.s20.r,
              ),
              SizedBox(width: AppSize.s8.w),
              Text(
                AppStrings.assistantUiSignalsText4,
                style: getBoldStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s13,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: onCancel,
                child: Padding(
                  padding: EdgeInsets.all(AppPadding.p4.r),
                  child: Icon(
                    Icons.close_rounded,
                    size: AppSize.s18.r,
                    color: ColorManager.textTertiary,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s10.h),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p12.w,
              vertical: AppPadding.p4.h,
            ),
            decoration: BoxDecoration(
              color: ColorManager.surfaceVariant,
              borderRadius: BorderRadius.circular(AppRadius.r12.r),
              border: Border.all(color: ColorManager.border, width: AppSize.s1),
            ),
            child: TextField(
              controller: editController,
              focusNode: editFocusNode,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              textInputAction: TextInputAction.send,
              style: getMediumStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s14,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                isDense: true,
                hintText: AppStrings.voiceRecordingCardsText2,
              ),
              onChanged: (String val) {
                onTextEdited?.call(val);
              },
              onSubmitted: (String val) {
                if (val.trim().isNotEmpty) {
                  onSend?.call(val.trim());
                }
              },
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: editController,
            builder: (BuildContext context, TextEditingValue editValue, _) {
              final Map<String, List<String>> customerSuggestions = normalizer
                  .findCustomerSuggestions(editValue.text, knownCustomers);
              if (customerSuggestions.isEmpty) {
                return const SizedBox.shrink();
              }
              return Padding(
                padding: EdgeInsets.only(top: AppPadding.p8.h),
                child: Wrap(
                  spacing: AppSize.s6.w,
                  runSpacing: AppSize.s4.h,
                  children: customerSuggestions.entries.expand((
                    MapEntry<String, List<String>> e,
                  ) {
                    return e.value.map((String candidate) {
                      return ActionChip(
                        avatar: Icon(
                          Icons.person_outline_rounded,
                          size: AppSize.s13.r,
                          color: ColorManager.primary,
                        ),
                        label: Text(
                          candidate,
                          style: getRegularStyle(
                            color: ColorManager.primary,
                            fontSize: FontSize.s11,
                          ),
                        ),
                        backgroundColor: ColorManager.lightPrimary,
                        side: BorderSide.none,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.r12.r),
                        ),
                        onPressed: () {
                          final String replaced = editController.text
                              .replaceAll(e.key, candidate);
                          editController.text = replaced;
                          onTextEdited?.call(replaced);
                        },
                      );
                    });
                  }).toList(),
                ),
              );
            },
          ),
          SizedBox(height: AppSize.s12.h),
          Row(
            children: <Widget>[
              OutlinedButton.icon(
                onPressed: onAppend,
                icon: Icon(Icons.mic_rounded, size: AppSize.s15.r),
                label: Text(
                  AppStrings.voiceRecordingCardsText3,
                  style: getBoldStyle(
                    color: ColorManager.primary,
                    fontSize: FontSize.s11,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ColorManager.primary,
                  side: const BorderSide(
                    color: ColorManager.primary,
                    width: AppSize.s1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p10.w,
                    vertical: AppPadding.p8.h,
                  ),
                ),
              ),
              SizedBox(width: AppSize.s8.w),
              OutlinedButton.icon(
                onPressed: onReRecord,
                icon: Icon(Icons.replay_rounded, size: AppSize.s15.r),
                label: Text(
                  AppStrings.voiceRecordingCardsText4,
                  style: getBoldStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ColorManager.textSecondary,
                  side: const BorderSide(
                    color: ColorManager.border,
                    width: AppSize.s1,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p10.w,
                    vertical: AppPadding.p8.h,
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  final String trimmed = editController.text.trim();
                  if (trimmed.isNotEmpty) {
                    onSend?.call(trimmed);
                  }
                },
                icon: const Icon(Icons.send_rounded, size: AppSize.s15),
                label: Text(
                  AppStrings.submit,
                  style: getBoldStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s12,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  foregroundColor: ColorManager.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppPadding.p16.w,
                    vertical: AppPadding.p8.h,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class VoicePermissionCard extends StatelessWidget {
  final bool isPermanent;

  const VoicePermissionCard({super.key, required this.isPermanent});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.p16.w),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.mic_off_rounded,
            size: AppSize.s36.r,
            color: ColorManager.secondary,
          ),
          SizedBox(height: AppSize.s8.h),
          Text(
            AppStrings.voiceRecordingCardsText5,
            style: getBoldStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s14,
            ),
          ),
          SizedBox(height: AppSize.s4.h),
          Text(
            AppStrings.voiceRecordingCardsText6,
            textAlign: TextAlign.center,
            style: getRegularStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s12,
            ),
          ),
          SizedBox(height: AppSize.s12.h),
          ElevatedButton(
            onPressed: () {
              if (isPermanent) {
                openAppSettings();
              } else {
                Permission.microphone.request();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.r12.r),
              ),
            ),
            child: Text(
              isPermanent
                  ? AppStrings.voiceRecordingCardsText7
                  : AppStrings.voiceRecordingCardsText8,
              style: getBoldStyle(
                color: ColorManager.white,
                fontSize: FontSize.s12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class VoiceErrorCard extends StatelessWidget {
  final String errorMsg;
  final VoidCallback onCancel;

  const VoiceErrorCard({
    super.key,
    required this.errorMsg,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppPadding.p16.w),
      color: ColorManager.lightError,
      child: Row(
        children: <Widget>[
          Icon(
            Icons.error_outline_rounded,
            color: ColorManager.error,
            size: AppSize.s18.r,
          ),
          SizedBox(width: AppSize.s8.w),
          Expanded(
            child: Text(
              errorMsg,
              style: getMediumStyle(
                color: ColorManager.error,
                fontSize: FontSize.s12,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close_rounded, size: AppSize.s16),
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }
}
