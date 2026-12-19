import 'package:flutter/material.dart';
import 'package:mizan/app/services/speech_output_service.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

/// شريط الصوت تحت تنبيه الثقة: جرّب الصوت + حالة المحرك + محادثة
/// مستمرة + نطق الردود + مقاطعة أثناء الكلام. قابل للسكرول أفقياً
/// عشان ما يعملش overflow على الشاشات الصغيرة.
class AssistantVoiceStrip extends StatelessWidget {
  final SpeechOutputService speech;
  final bool continuous;
  final bool speakReplies;
  final VoidCallback onToggleContinuous;
  final VoidCallback onToggleSpeakReplies;

  const AssistantVoiceStrip({
    super.key,
    required this.speech,
    required this.continuous,
    required this.speakReplies,
    required this.onToggleContinuous,
    required this.onToggleSpeakReplies,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Row(
        children: <Widget>[
          ActionChip(
            avatar: const Icon(Icons.record_voice_over_rounded, size: 18),
            label: const Text(AppStrings.raasVoiceTest),
            onPressed: () => speech.testVoice(),
          ),
          const SizedBox(width: 8),
          FilterChip(
            avatar: const Icon(Icons.loop_rounded, size: 18),
            label: const Text(AppStrings.raasContinuousVoice),
            selected: continuous,
            onSelected: (_) => onToggleContinuous(),
          ),
          const SizedBox(width: 8),
          FilterChip(
            avatar: const Icon(Icons.volume_up_rounded, size: 18),
            label: const Text(AppStrings.raasSpeakReplies),
            selected: speakReplies,
            onSelected: (_) => onToggleSpeakReplies(),
          ),
          const SizedBox(width: 8),
          ValueListenableBuilder<SpeechStatus>(
            valueListenable: speech.status,
            builder: (BuildContext context, SpeechStatus status, _) {
              if (status == SpeechStatus.speakingDevice ||
                  status == SpeechStatus.speakingServer) {
                return ActionChip(
                  avatar: const Icon(Icons.mic_rounded, size: 18),
                  label: const Text(AppStrings.raasInterruptVoice),
                  backgroundColor: context.mizan.errorContainer,
                  onPressed: speech.interrupt,
                );
              }
              if (status == SpeechStatus.failed) {
                return const Chip(
                  avatar: Icon(Icons.volume_off_rounded, size: 18),
                  label: Text(AppStrings.raasVoiceFailed),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}
