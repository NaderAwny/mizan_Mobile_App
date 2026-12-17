import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/presentation/assistant/assistant_chat_cubit/assistant_chat_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_chat_cubit/assistant_chat_state.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_state.dart';
import 'package:mizan/presentation/assistant/ux/assistant_ui_signals.dart';
import 'package:mizan/presentation/assistant/ux/comparison.dart';
import 'package:mizan/presentation/assistant/ux/orb_reactive.dart';
import 'package:mizan/presentation/assistant/ux/suggestions.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_message_card.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_orb.dart';
import 'package:mizan/presentation/assistant/view/widgets/thinking_counter_widget.dart';
import 'package:mizan/presentation/assistant/view/widgets/user_bubble.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class AssistantChatAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final ValueNotifier<VoiceUiState> voiceStateListenable;
  final VoidCallback? onVoiceSettingsTap;

  const AssistantChatAppBar({
    super.key,
    required this.voiceStateListenable,
    this.onVoiceSettingsTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: ColorManager.background,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: ColorManager.textPrimary,
          size: AppSize.s20,
        ),
        onPressed: () => context.popOrGo(Routes.homeRoute),
      ),
      actions: <Widget>[
        if (onVoiceSettingsTap != null)
          IconButton(
            icon: const Icon(
              Icons.record_voice_over_rounded,
              color: ColorManager.textPrimary,
              size: AppSize.s20,
            ),
            tooltip: 'إعدادات الصوت',
            onPressed: onVoiceSettingsTap,
          ),
      ],
      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            AppStrings.assistantTitle,
            style: getBoldStyle(
              color: ColorManager.textPrimary,
              fontSize: FontSize.s16,
            ),
          ),
          SizedBox(height: AppSize.s2.h),
          ValueListenableBuilder<VoiceUiState>(
            valueListenable: voiceStateListenable,
            builder: (BuildContext context, VoiceUiState vs, Widget? child) {
              return Text(
                vs.arabicLabel,
                style: getRegularStyle(
                  color: vs == VoiceUiState.error
                      ? ColorManager.error
                      : ColorManager.textSecondary,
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

class AssistantTrustNotice extends StatelessWidget {
  const AssistantTrustNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppMargin.m24.w,
        vertical: AppMargin.m4.h,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p14.w,
        vertical: AppPadding.p6.h,
      ),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r20.r),
        border: Border.all(color: ColorManager.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.shield_outlined,
            size: AppSize.s14.r,
            color: ColorManager.secondary,
          ),
          SizedBox(width: AppSize.s6.w),
          Text(
            AppStrings.assistantChatSectionsText1,
            style: getMediumStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s11,
            ),
          ),
        ],
      ),
    );
  }
}

class AssistantQuickSuggestions extends StatelessWidget {
  static const List<String> _suggestions = <String>[
    AppStrings.assistantChatSectionsText2,
    AppStrings.suggestionsText1,
    AppStrings.assistantChatSectionsText3,
    AppStrings.assistantChatSectionsText4,
  ];

  final ValueChanged<String> onSuggestionSelected;

  const AssistantQuickSuggestions({
    super.key,
    required this.onSuggestionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.p20.w),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: AppSize.s8.w,
        runSpacing: AppSize.s8.h,
        children: _suggestions.map((String text) {
          return ActionChip(
            label: Text(
              text,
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
            onPressed: () => onSuggestionSelected(text),
          );
        }).toList(),
      ),
    );
  }
}

class AssistantEmptyWelcomeState extends StatelessWidget {
  final AssistantChatState chatState;
  final AssistantUiSignals signals;
  final VoidCallback onMicTap;
  final VoidCallback onRetryLast;
  final ValueChanged<String> onSuggestionSelected;

  const AssistantEmptyWelcomeState({
    super.key,
    required this.chatState,
    required this.signals,
    required this.onMicTap,
    required this.onRetryLast,
    required this.onSuggestionSelected,
  });

  @override
  Widget build(BuildContext context) {
    final bool isThinking = chatState.flowState is LoadingState;

    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(height: AppSize.s12.h),
            GestureDetector(
              onTap: onMicTap,
              child: OrbReactive(
                signals: signals,
                orb: AssistantOrb(
                  size: OrbSize.large,
                  state: isThinking ? OrbState.thinking : OrbState.idle,
                  heroTag: 'assistant_orb',
                  diameter: AppSize.s176.r,
                ),
                ringColor: ColorManager.secondary,
                size: AppSize.s200.r,
              ),
            ),
            SizedBox(height: AppSize.s20.h),
            Text(
              AppStrings.assistantTitle,
              style: getBoldStyle(
                color: ColorManager.textPrimary,
                fontSize: FontSize.s22,
              ),
            ),
            SizedBox(height: AppSize.s6.h),
            ValueListenableBuilder<VoiceUiState>(
              valueListenable: signals.voiceState,
              builder: (BuildContext context, VoiceUiState vs, Widget? child) {
                return Text(
                  vs == VoiceUiState.idle
                      ? AppStrings.assistantUiSignalsText6
                      : vs.arabicLabel,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s13,
                  ),
                );
              },
            ),
            SizedBox(height: AppSize.s20.h),
            if (isThinking) ...<Widget>[
              ThinkingCounterWidget(onTimeoutRetry: onRetryLast),
            ] else ...<Widget>[
              AssistantQuickSuggestions(
                onSuggestionSelected: onSuggestionSelected,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AssistantChatMessagesList extends StatelessWidget {
  final AssistantChatState chatState;
  final ScrollController scrollController;
  final bool Function(String id) isMessageAnimated;
  final ValueChanged<String> onMessageAnimated;
  final ValueChanged<String> onOptionSelected;
  final ValueChanged<Suggestion> onSuggestionTap;
  final Future<double?> Function(ComparisonSource source, bool isPurchases)?
  onFetchComparison;

  const AssistantChatMessagesList({
    super.key,
    required this.chatState,
    required this.scrollController,
    required this.isMessageAnimated,
    required this.onMessageAnimated,
    required this.onOptionSelected,
    required this.onSuggestionTap,
    this.onFetchComparison,
  });

  @override
  Widget build(BuildContext context) {
    final bool isThinking = chatState.flowState is LoadingState;

    int lastAssistantIndex = -1;
    String? lastUserText;
    for (int i = chatState.messages.length - 1; i >= 0; i--) {
      final ChatMessage m = chatState.messages[i];
      if (lastAssistantIndex == -1 && m.sender == ChatSender.assistant) {
        lastAssistantIndex = i;
      }
      if (lastUserText == null && m.sender == ChatSender.user) {
        lastUserText = m.text;
      }
    }

    return ListView.builder(
      controller: scrollController,
      scrollCacheExtent: const ScrollCacheExtent.pixels(600),
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: AppPadding.p8.h),
      itemCount: chatState.messages.length + (isThinking ? 1 : 0),
      itemBuilder: (BuildContext context, int index) {
        if (index == chatState.messages.length && isThinking) {
          return ThinkingCounterWidget(
            key: const ValueKey<String>('thinking_counter'),
            onTimeoutRetry: () {
              context.read<AssistantChatCubit>().retryLast();
            },
          );
        }

        final ChatMessage msg = chatState.messages[index];

        if (msg.sender == ChatSender.user) {
          return UserBubble(
            key: ValueKey<String>(msg.id),
            message: msg,
            onRetry: () {
              context.read<AssistantChatCubit>().retryLast();
            },
          );
        }

        return AssistantMessageCard(
          key: ValueKey<String>(msg.id),
          message: msg,
          isActionExpired: chatState.isActionExpired,
          isExecutingAction: chatState.isExecutingAction,
          isLastMessage: index == lastAssistantIndex,
          lastUserText: lastUserText,
          isAnimated: isMessageAnimated(msg.id),
          onAnimated: () => onMessageAnimated(msg.id),
          onConfirm: () {
            context.read<AssistantChatCubit>().confirm();
          },
          onCancel: () {
            context.read<AssistantChatCubit>().cancel();
          },
          onOptionSelected: onOptionSelected,
          onSuggestionTap: onSuggestionTap,
          onFetchComparison: onFetchComparison,
        );
      },
    );
  }
}

class AssistantChatBottomBar extends StatelessWidget {
  final TextEditingController textController;
  final FocusNode focusNode;
  final ValueChanged<String> onSendText;

  const AssistantChatBottomBar({
    super.key,
    required this.textController,
    required this.focusNode,
    required this.onSendText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p16.w,
        vertical: AppPadding.p10.h,
      ),
      decoration: const BoxDecoration(
        color: ColorManager.surface,
        border: Border(top: BorderSide(color: ColorManager.border)),
      ),
      child: Row(
        children: <Widget>[
          BlocSelector<AssistantVoiceCubit, AssistantVoiceState, bool>(
            selector: (AssistantVoiceState voiceState) => voiceState.maybeWhen(
              listening: (String _, double _) => true,
              greeting: () => true,
              orElse: () => false,
            ),
            builder: (BuildContext context, bool isActive) {
              return IconButton(
                onPressed: () {
                  context.read<AssistantVoiceCubit>().onMicTap();
                },
                icon: CircleAvatar(
                  backgroundColor: isActive
                      ? ColorManager.successContainer
                      : ColorManager.lightPrimary,
                  radius: AppRadius.r20.r,
                  child: SvgPicture.asset(
                    IconAssets.mic,
                    width: AppSize.s20.r,
                    height: AppSize.s20.r,
                    colorFilter: ColorFilter.mode(
                      isActive ? ColorManager.success : ColorManager.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(width: AppSize.s8.w),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.p14.w),
              decoration: BoxDecoration(
                color: ColorManager.surfaceVariant,
                borderRadius: BorderRadius.circular(AppRadius.r24.r),
              ),
              child: TextField(
                controller: textController,
                focusNode: focusNode,
                textInputAction: TextInputAction.send,
                decoration: const InputDecoration(
                  hintText: AppStrings.assistantChatSectionsText5,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    vertical: AppPadding.p10,
                  ),
                ),
                onSubmitted: (String value) {
                  final String text = value.trim();
                  if (text.isNotEmpty) {
                    onSendText(text);
                    textController.clear();
                  }
                },
              ),
            ),
          ),
          SizedBox(width: AppSize.s8.w),
          IconButton(
            onPressed: () {
              final String text = textController.text.trim();
              if (text.isNotEmpty) {
                onSendText(text);
                textController.clear();
              }
            },
            icon: CircleAvatar(
              backgroundColor: ColorManager.primary,
              radius: AppRadius.r18.r,
              child: const Icon(
                Icons.arrow_upward_rounded,
                color: ColorManager.white,
                size: AppSize.s20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
