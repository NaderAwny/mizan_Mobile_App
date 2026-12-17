import 'package:flutter/material.dart';
import 'package:mizan/app/services/domain_text_normalizer.dart';
import 'package:mizan/presentation/assistant/assistant_voice_cubit/assistant_voice_state.dart';
import 'package:mizan/presentation/assistant/view/widgets/voice_recording_cards.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// VoiceRecordingPanel — Overlay bottom panel showing live transcription,
/// interactive editable transcript, customer suggestions, and quick actions:
/// (🎤 كمّل كلام | 🔄 أعد التسجيل | ✕ إلغاء | ➤ إرسال)
/// ─────────────────────────────────────────────────────────────────────────────
class VoiceRecordingPanel extends StatefulWidget {
  final AssistantVoiceState state;
  final VoidCallback onCancel;
  final ValueChanged<String>? onSend;
  final VoidCallback? onAppend;
  final VoidCallback? onReRecord;
  final ValueChanged<String>? onTextEdited;
  final List<String> knownCustomers;

  const VoiceRecordingPanel({
    super.key,
    required this.state,
    required this.onCancel,
    this.onSend,
    this.onAppend,
    this.onReRecord,
    this.onTextEdited,
    this.knownCustomers = const <String>[],
  });

  @override
  State<VoiceRecordingPanel> createState() => _VoiceRecordingPanelState();
}

class _VoiceRecordingPanelState extends State<VoiceRecordingPanel> {
  late final TextEditingController _editController;
  late final FocusNode _editFocusNode;
  final DomainTextNormalizer _normalizer = DomainTextNormalizer();

  @override
  void initState() {
    super.initState();
    _editController = TextEditingController();
    _editFocusNode = FocusNode();
    _syncReviewText(widget.state);
  }

  @override
  void didUpdateWidget(covariant VoiceRecordingPanel oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncReviewText(widget.state);
  }

  void _syncReviewText(AssistantVoiceState state) {
    state.maybeWhen(
      reviewing: (String text, _) {
        if (_editController.text != text) {
          _editController.text = text;
          _editController.selection = TextSelection.fromPosition(
            TextPosition(offset: text.length),
          );
        }
      },
      orElse: () {},
    );
  }

  @override
  void dispose() {
    _editController.dispose();
    _editFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.state.maybeWhen(
      listening: (String partialText, double soundLevel) {
        return VoiceListeningCard(
          partialText: partialText,
          onCancel: widget.onCancel,
        );
      },
      reviewing: (String recognizedText, double countdown) {
        return VoiceReviewingCard(
          editController: _editController,
          editFocusNode: _editFocusNode,
          normalizer: _normalizer,
          knownCustomers: widget.knownCustomers,
          onCancel: widget.onCancel,
          onSend: widget.onSend,
          onAppend: widget.onAppend,
          onReRecord: widget.onReRecord,
          onTextEdited: widget.onTextEdited,
        );
      },
      permissionDenied: (bool isPermanent) {
        return VoicePermissionCard(isPermanent: isPermanent);
      },
      error: (AssistantVoiceErrorKind kind, String? message) {
        return VoiceErrorCard(
          errorMsg: message ?? AppStrings.voiceRecordingPanelText1,
          onCancel: widget.onCancel,
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}
