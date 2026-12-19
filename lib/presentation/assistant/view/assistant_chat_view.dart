import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/services/raas_settings_service.dart';
import 'package:mizan/app/services/speech_output_service.dart';
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/domain/model/raas/agent_step.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_voice_strip.dart';
import 'package:mizan/presentation/live_execution/live_execution_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_chat_cubit/assistant_chat_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_chat_cubit/assistant_chat_state.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_cubit.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_state.dart';
import 'package:mizan/presentation/assistant/ux/assistant_ui_signals.dart';
import 'package:mizan/presentation/assistant/ux/sound_level_normalizer.dart';
import 'package:mizan/presentation/assistant/ux/suggestions.dart';
import 'package:mizan/presentation/assistant/view/widgets/assistant_chat_sections.dart';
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
  /// true = افتح في وضع الاستماع على طول (الأيقونة العائمة).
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

  // RaaS v2: محادثة صوتية متدفقة بأقرب بديل مجاني — استماع مستمر،
  // الرد بيتقسم جمل تنطق تباعاً، وبعدها الاستماع يرجع لوحده.
  // (مش Gemini Live: مفيش full-duplex، دي أدوار متتابعة سريعة.)
  bool _continuousVoice = false;
  bool _speakReplies = false;
  String? _lastSpokenMessageId;
  String? _lastLiveMessageId;

  SpeechOutputService get _speech => getIt<SpeechOutputService>();

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _focusNode = FocusNode();
    _scrollController = ScrollController();
    _signals = AssistantUiSignals();
    _soundNormalizer = SoundLevelNormalizer();
    if (getIt.isRegistered<RaasSettingsService>()) {
      _speakReplies = getIt<RaasSettingsService>().speakReplies;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AssistantVoiceCubit>().preWarm();
        if (widget.autoListen) {
          context.read<AssistantVoiceCubit>().onMicTap();
        }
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

  void _onChatStateChanged(BuildContext context, AssistantChatState state) {
    if (state.messages.isEmpty) return;
    final ChatMessage last = state.messages.last;
    if (last.sender != ChatSender.assistant) return;

    // العرض الحي: سلسلة خطوات أو عملية مالية معلقة بتتنفذ قدام صاحب المحل.
    final List<AgentStep> steps = extractAgentSteps(last.payload);
    final bool hasPending = state.pendingAction != null;
    final bool stepsInProgress = steps.any(
      (AgentStep step) =>
          step.status == AgentStepStatus.pending ||
          step.status == AgentStepStatus.running,
    );
    if ((stepsInProgress || hasPending) &&
        _lastLiveMessageId != last.id &&
        getIt.isRegistered<LiveExecutionCubit>()) {
      _lastLiveMessageId = last.id;
      final AssistantChatCubit chatCubit = context.read<AssistantChatCubit>();
      getIt<LiveExecutionCubit>().start(
        backendSteps: steps,
        hasPendingFinancialAction: hasPending,
        pendingSummary: state.pendingAction?.summary ?? last.text,
        onConfirmFinancial: chatCubit.confirm,
        onCancelFinancial: chatCubit.cancel,
        onEditedCommand: (String corrected) async {
          await chatCubit.sendText(corrected);
        },
      );
    }

    // نطق الرد جملة جملة، وبعده الاستماع يرجع في الوضع المستمر.
    if (getIt.isRegistered<SpeechOutputService>() &&
        (_continuousVoice || _speakReplies) &&
        _lastSpokenMessageId != last.id &&
        last.text.trim().isNotEmpty) {
      _lastSpokenMessageId = last.id;
      _speech.speak(last.text).then((_) {
        if (mounted && _continuousVoice) {
          context.read<AssistantVoiceCubit>().onMicTap();
        }
      });
    }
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
                if (text.trim().isNotEmpty) {
                  context.read<AssistantChatCubit>().sendText(text.trim());
                  _scrollToBottom();
                }
              },
              error: (_, _) {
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
              _signals.voiceState.value = VoiceUiState.error;
            } else {
              final AssistantVoiceState voiceState = context
                  .read<AssistantVoiceCubit>()
                  .state;
              final bool isVoiceActive = voiceState.maybeWhen(
                greeting: () => true,
                listening: (_, _) => true,
                reviewing: (_, _) => true,
                orElse: () => false,
              );
              if (!isVoiceActive) {
                _signals.voiceState.value = VoiceUiState.idle;
              }
            }
            _scrollToBottom();
            _onChatStateChanged(context, chatState);
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: ColorManager.background,
        appBar: AssistantChatAppBar(voiceStateListenable: _signals.voiceState),
        body: SafeArea(
          child: Column(
            children: <Widget>[
              // Top trust badge
              const AssistantTrustNotice(),

              // شريط الصوت: جرّب الصوت / محادثة مستمرة / نطق الردود
              if (getIt.isRegistered<SpeechOutputService>())
                AssistantVoiceStrip(
                  speech: _speech,
                  continuous: _continuousVoice,
                  speakReplies: _speakReplies,
                  onToggleContinuous: () {
                    setState(() => _continuousVoice = !_continuousVoice);
                    if (_continuousVoice) {
                      context.read<AssistantVoiceCubit>().onMicTap();
                    } else {
                      _speech.interrupt();
                    }
                  },
                  onToggleSpeakReplies: () {
                    setState(() => _speakReplies = !_speakReplies);
                    if (getIt.isRegistered<RaasSettingsService>()) {
                      getIt<RaasSettingsService>()
                          .setSpeakReplies(_speakReplies);
                    }
                    if (!_speakReplies) _speech.interrupt();
                  },
                ),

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
                        readyToSend: (String _) => true,
                        orElse: () => false,
                      );
                      final bool currHidden = curr.maybeWhen(
                        idle: () => true,
                        requestingPermission: () => true,
                        greeting: () => true,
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
                          context.read<AssistantVoiceCubit>().cancelListening();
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
