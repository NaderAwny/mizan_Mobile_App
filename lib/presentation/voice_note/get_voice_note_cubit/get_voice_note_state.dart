import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mizan/domain/model/voice_note_model/voice_note_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

part 'get_voice_note_state.freezed.dart';

@freezed
abstract class GetListVoiceNotesState with _$GetListVoiceNotesState {
  const factory GetListVoiceNotesState({
    FlowState? flowState,
    List<VoiceNoteModel>? data,
    @Default(false) bool isLoadingMore,
    @Default(true) bool hasMore,
    @Default(0) int selectedFilterIndex,
    @Default('') String searchQuery,
    String? currentlyPlayingId,
    @Default(0.0) double playbackProgress,
    @Default(Duration.zero) Duration currentPosition,
    @Default(Duration.zero) Duration currentAudioDuration,
  }) = _GetListVoiceNotesState;
}
