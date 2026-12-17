import 'package:flutter/foundation.dart';
import '../../resources/strings_manager.dart';

/// Available UI states for voice interaction in "يا ميزان"
enum VoiceUiState {
  idle,
  listening,
  silenceCountdown,
  thinking,
  speaking,
  editing,
  error;

  /// User-facing descriptive Arabic status text
  String get arabicLabel {
    switch (this) {
      case VoiceUiState.listening:
        return AppStrings.assistantUiSignalsText1;
      case VoiceUiState.silenceCountdown:
      case VoiceUiState.thinking:
        return AppStrings.assistantUiSignalsText2;
      case VoiceUiState.speaking:
        return AppStrings.assistantUiSignalsText3;
      case VoiceUiState.editing:
        return AppStrings.assistantUiSignalsText4;
      case VoiceUiState.error:
        return AppStrings.assistantUiSignalsText5;
      case VoiceUiState.idle:
        return AppStrings.assistantUiSignalsText6;
    }
  }
}

/// AssistantUiSignals — Lightweight ValueNotifier bridge between voice/chat layers and the UI
class AssistantUiSignals {
  final ValueNotifier<VoiceUiState> voiceState = ValueNotifier<VoiceUiState>(
    VoiceUiState.idle,
  );

  /// Normalized sound level 0.0 .. 1.0 (throttled to <= 30 updates/sec)
  final ValueNotifier<double> soundLevel = ValueNotifier<double>(0.0);

  /// Auto-send countdown progress 0.0 .. 1.0
  final ValueNotifier<double> countdown = ValueNotifier<double>(0.0);

  void dispose() {
    voiceState.dispose();
    soundLevel.dispose();
    countdown.dispose();
  }
}
