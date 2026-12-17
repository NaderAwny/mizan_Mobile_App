import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/di/di.dart';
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
  const AssistantChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: <BlocProvider<dynamic>>[
        BlocProvider<AssistantChatCubit>(
          create: (_) => getIt<AssistantChatCubit>()..ensureSession(),
        ),
        BlocProvider<AssistantVoiceCubit>(
          create: (_) => getIt<AssistantVoiceCubit>(),
        ),
      ],
      child: const _AssistantChatScreen(),
    );
  }
}

class _AssistantChatScreen extends StatefulWidget {
  const _AssistantChatScreen();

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

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
    _focusNode = FocusNode();
    _scrollController = ScrollController();
    _signals = AssistantUiSignals();
    _soundNormalizer = SoundLevelNormalizer();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AssistantVoiceCubit>().preWarm();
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
                              Navigator.of(context).pushNamed(s.route!);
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
