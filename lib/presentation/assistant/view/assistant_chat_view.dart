import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/quick_access_service.dart';
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/presentation/assistant/assistant_chat_cubit/assistant_chat_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_chat_cubit/assistant_chat_state.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_state.dart';
import 'package:mizan/presentation/assistant/ux/assistant_ui_signals.dart';
import 'package:mizan/presentation/assistant/ux/sound_level_normalizer.dart';
import 'package:mizan/presentation/assistant/ux/suggestions.dart';
import 'package:mizan/presentation/assistant/ux/voice_loop_policy.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_chat_sections.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_voice_settings_sheet.dart';
import 'package:mizan/presentation/assistant/view/widgets/voice_recording_panel.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AssistantChatView — "يا ميزان" AI Assistant Chat Screen
/// Integrates the living reactive Orb, count-up numbers, dynamic suggestions,
/// thinking counter, and voice interaction.
/// ─────────────────────────────────────────────────────────────────────────────
class AssistantChatView extends StatelessWidget {
  /// فتح من وصول سريع (Shortcut/Tile/Widget): ابدأ الاستماع على طول.
  final bool autoListen;

  const AssistantChatView({super.key, this.autoListen = false});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AssistantChatCubit>(
      create: (_) => getIt<AssistantChatCubit>()..ensureSession(),
      child: BlocProvider<AssistantVoiceCubit>(
        create: (_) => getIt<AssistantVoiceCubit>(),
        child: _AssistantChatScreen(autoListen: autoListen),
      ),
    );
  }
}

class _AssistantChatScreen extends StatefulWidget {
  final bool autoListen;

  const _AssistantChatScreen({this.autoListen = false});

  @override
  State<_AssistantChatScreen> createState() => _AssistantChatScreenState();
}

class _AssistantChatScreenState extends State<_AssistantChatScreen> {
  late final TextEditingController _textController;
  late final FocusNode _focusNode;
  late final ScrollController _scrollController;
  late final AssistantUiSignals _signals;
  late final SoundLevelNormalizer _soundNormalizer;
  final Set<String> _animatedMessageIds = <String>{};

  /// حلقة المحادثة الصوتية شغالة؟ بتتفعل لما الكلام ييجي بالصوت،
  /// وبتقف عند رد نهائي أو "خلاص" أو إلغاء أو خطأ.
  bool _voiceLoopActive = false;
  final Set<String> _spokenMessageIds = <String>{};

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _focusNode = FocusNode();
    _scrollController = ScrollController();
    _signals = AssistantUiSignals();
    _soundNormalizer = SoundLevelNormalizer();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final AssistantVoiceCubit voiceCubit = context
          .read<AssistantVoiceCubit>();
      await voiceCubit.preWarm();
      if (!mounted) return;
      // وصول سريع: من الـ route extra أو من طلب معلّق (Shortcut/Tile/Widget)
      final bool shouldAutoListen =
          widget.autoListen || QuickAccessService.consumePendingAutoListen();
      if (shouldAutoListen) {
        _voiceLoopActive = true;
        await voiceCubit.startVoiceConversation();
      }
    });
  }

  @override
  void dispose() {
    _signals.dispose();
    _textController.dispose();
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: AppDuration.d300,
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  void _markMessageAnimated(String id) {
    if (_animatedMessageIds.length >= 100 &&
        !_animatedMessageIds.contains(id)) {
      _animatedMessageIds.remove(_animatedMessageIds.first);
    }
    _animatedMessageIds.add(id);
  }

  void _sendPrompt(BuildContext context, String text) {
    context.read<AssistantChatCubit>().sendText(text);
    _scrollToBottom();
  }

  /// التعامل مع كلام المستخدم في حلقة الصوت:
  /// "خلاص" تنهي، وأثناء انتظار تأكيد: أكّد/لأ تتنفذ على المسارات
  /// الحالية، وأي كلام تاني يتبعت كتعديل للباك إند.
  void _handleVoiceText(BuildContext context, String text) {
    final AssistantChatCubit chatCubit = context.read<AssistantChatCubit>();
    final AssistantVoiceCubit voiceCubit = context
        .read<AssistantVoiceCubit>();
    final String trimmed = text.trim();
    if (trimmed.isEmpty) return;

    _voiceLoopActive = true;
    voiceCubit.autoSendEnabled = true;

    if (VoiceLoopPolicy.isStopPhrase(trimmed)) {
      _voiceLoopActive = false;
      voiceCubit.autoSendEnabled = false;
      if (chatCubit.state.pendingAction != null) {
        chatCubit.cancel();
      }
      return;
    }

    if (chatCubit.state.pendingAction != null) {
      switch (VoiceLoopPolicy.classifyConfirmation(trimmed)) {
        case VoiceConfirmationIntent.confirm:
          chatCubit.confirm();
          return;
        case VoiceConfirmationIntent.cancel:
          chatCubit.cancel();
          return;
        case VoiceConfirmationIntent.stop:
          _voiceLoopActive = false;
          voiceCubit.autoSendEnabled = false;
          chatCubit.cancel();
          return;
        case VoiceConfirmationIntent.modify:
          break; // تعديل: كمّل للإرسال العادي تحت
      }
    }

    _sendPrompt(context, trimmed);
  }

  /// نطق أحدث رد من المساعد لو الحلقة شغالة، والرجوع للاستماع
  /// لو الرد سؤال توضيح أو تأكيد.
  void _maybeSpeakLatestReply(BuildContext context) {
    if (!_voiceLoopActive) return;
    final AssistantChatState chatState = context
        .read<AssistantChatCubit>()
        .state;
    if (chatState.messages.isEmpty) return;
    final ChatMessage last = chatState.messages.last;
    if (last.sender != ChatSender.assistant) return;
    if (_spokenMessageIds.contains(last.id)) return;
    _spokenMessageIds.add(last.id);

    final bool resume = VoiceLoopPolicy.shouldResumeListening(last.type);
    if (!resume) {
      _voiceLoopActive = false;
    }
    context.read<AssistantVoiceCubit>().speakReply(
      last.spokenText ?? last.text,
      resumeListening: resume,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: <BlocListener<dynamic, dynamic>>[
        BlocListener<AssistantVoiceCubit, AssistantVoiceState>(
          listener: (BuildContext context, AssistantVoiceState voiceState) {
            voiceState.when(
              idle: () {
                _signals.soundLevel.value = 0.0;
                _signals.countdown.value = 0.0;
                final AssistantChatState chatState = context
                    .read<AssistantChatCubit>()
                    .state;
                if (chatState.flowState is LoadingState) {
                  _signals.voiceState.value = VoiceUiState.thinking;
                } else {
                  _signals.voiceState.value = VoiceUiState.idle;
                }
              },
              requestingPermission: () {
                _signals.voiceState.value = VoiceUiState.listening;
              },
              permissionDenied: (_) {
                _signals.voiceState.value = VoiceUiState.error;
              },
              greeting: () {
                _signals.voiceState.value = VoiceUiState.speaking;
              },
              speaking: () {
                _signals.voiceState.value = VoiceUiState.speaking;
              },
              listening: (String _, double rawLevel) {
                _signals.voiceState.value = VoiceUiState.listening;
                _signals.soundLevel.value = _soundNormalizer.normalize(
                  rawLevel,
                  DateTime.now(),
                );
              },
              reviewing: (String _, double autoSendCountdown) {
                _signals.voiceState.value = VoiceUiState.editing;
                _signals.countdown.value = (autoSendCountdown / 1.5).clamp(
                  0.0,
                  1.0,
                );
              },
              readyToSend: (String text) {
                _signals.voiceState.value = VoiceUiState.thinking;
                _handleVoiceText(context, text);
              },
              error: (_, _) {
                _voiceLoopActive = false;
                context.read<AssistantVoiceCubit>().autoSendEnabled = false;
                _signals.voiceState.value = VoiceUiState.error;
              },
            );
          },
        ),
        BlocListener<AssistantChatCubit, AssistantChatState>(
          listenWhen: (AssistantChatState prev, AssistantChatState curr) =>
              prev.flowState != curr.flowState ||
              prev.messages.length != curr.messages.length,
          listener: (BuildContext context, AssistantChatState chatState) {
            if (chatState.flowState is LoadingState) {
              _signals.voiceState.value = VoiceUiState.thinking;
            } else if (chatState.flowState is ErrorState) {
              _voiceLoopActive = false;
              context.read<AssistantVoiceCubit>().autoSendEnabled = false;
              _signals.voiceState.value = VoiceUiState.error;
            } else {
              _maybeSpeakLatestReply(context);
              final AssistantVoiceState voiceState = context
                  .read<AssistantVoiceCubit>()
                  .state;
              final bool isVoiceActive = voiceState.maybeWhen(
                greeting: () => true,
                speaking: () => true,
                listening: (_, _) => true,
                reviewing: (_, _) => true,
                orElse: () => false,
              );
              if (!isVoiceActive) {
                _signals.voiceState.value = VoiceUiState.idle;
              }
            }
            _scrollToBottom();
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: ColorManager.background,
        appBar: AssistantChatAppBar(
          voiceStateListenable: _signals.voiceState,
          onVoiceSettingsTap: () =>
              showAssistantVoiceSettingsSheet(context),
        ),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              // Top trust badge
              const AssistantTrustNotice(),

              // Messages / Content Body
              Expanded(
                child: BlocBuilder<AssistantChatCubit, AssistantChatState>(
                  buildWhen:
                      (AssistantChatState prev, AssistantChatState curr) =>
                          prev.messages != curr.messages ||
                          (prev.flowState is LoadingState) !=
                              (curr.flowState is LoadingState) ||
                          prev.isActionExpired != curr.isActionExpired ||
                          prev.isExecutingAction != curr.isExecutingAction,
                  builder:
                      (BuildContext context, AssistantChatState chatState) {
                        if (chatState.messages.isEmpty) {
                          return AssistantEmptyWelcomeState(
                            chatState: chatState,
                            signals: _signals,
                            onMicTap: () {
                              context.read<AssistantVoiceCubit>().onMicTap();
                            },
                            onRetryLast: () {
                              context.read<AssistantChatCubit>().retryLast();
                            },
                            onSuggestionSelected: (String text) {
                              _sendPrompt(context, text);
                              _textController.clear();
                            },
                          );
                        }
                        return AssistantChatMessagesList(
                          chatState: chatState,
                          scrollController: _scrollController,
                          isMessageAnimated: _animatedMessageIds.contains,
                          onMessageAnimated: _markMessageAnimated,
                          onFetchComparison: context
                              .read<AssistantChatCubit>()
                              .fetchComparisonValue,
                          onOptionSelected: (String option) {
                            _textController.text = option;
                            _sendPrompt(context, option);
                          },
                          onSuggestionTap: (Suggestion s) {
                            if (s.sendText != null) {
                              _sendPrompt(context, s.sendText!);
                            } else if (s.route != null) {
                              context.push(s.route!);
                            }
                          },
                        );
                      },
                ),
              ),

              // Voice Panel Overlay (if recording or reviewing)
              BlocBuilder<AssistantVoiceCubit, AssistantVoiceState>(
                buildWhen:
                    (AssistantVoiceState prev, AssistantVoiceState curr) {
                      final String? prevPartial = prev.maybeWhen(
                        listening: (String text, double _) => text,
                        orElse: () => null,
                      );
                      final String? currPartial = curr.maybeWhen(
                        listening: (String text, double _) => text,
                        orElse: () => null,
                      );
                      if (prevPartial != null && currPartial != null) {
                        return prevPartial != currPartial;
                      }
                      final bool prevHidden = prev.maybeWhen(
                        idle: () => true,
                        requestingPermission: () => true,
                        greeting: () => true,
                        speaking: () => true,
                        readyToSend: (String _) => true,
                        orElse: () => false,
                      );
                      final bool currHidden = curr.maybeWhen(
                        idle: () => true,
                        requestingPermission: () => true,
                        greeting: () => true,
                        speaking: () => true,
                        readyToSend: (String _) => true,
                        orElse: () => false,
                      );
                      if (prevHidden && currHidden) return false;
                      return prev != curr;
                    },
                builder:
                    (BuildContext context, AssistantVoiceState voiceState) {
                      return VoiceRecordingPanel(
                        state: voiceState,
                        onCancel: () {
                          _voiceLoopActive = false;
                          context
                              .read<AssistantVoiceCubit>()
                              .stopVoiceConversation();
                        },
                        onSend: (String text) {
                          context.read<AssistantVoiceCubit>().cancelListening();
                          _sendPrompt(context, text);
                        },
                        onAppend: () {
                          context.read<AssistantVoiceCubit>().appendSpeech();
                        },
                        onReRecord: () {
                          context.read<AssistantVoiceCubit>().reRecord();
                        },
                        onTextEdited: (String newText) {
                          context.read<AssistantVoiceCubit>().updateReviewText(
                            newText,
                          );
                        },
                      );
                    },
              ),

              // Bottom Input Bar
              AssistantChatBottomBar(
                textController: _textController,
                focusNode: _focusNode,
                onSendText: (String text) => _sendPrompt(context, text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
