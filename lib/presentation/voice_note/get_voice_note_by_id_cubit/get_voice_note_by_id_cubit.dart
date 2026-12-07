import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/voice_note_model/voice_note_model.dart';
import 'package:mizan/domain/use_case/voice_note/delete_voice_note_use_case.dart';
import 'package:mizan/domain/use_case/voice_note/get_voice_note_by_id_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_by_id_cubit/get_voice_note_by_id_state.dart';

@injectable
class GetVoiceNoteByIdCubit extends Cubit<GetVoiceNoteByIdState> {
  final GetVoiceNoteByIdUseCase _getVoiceNoteByIdUseCase;
  final DeleteVoiceNoteUseCase _deleteVoiceNoteUseCase;

  GetVoiceNoteByIdCubit(
    this._getVoiceNoteByIdUseCase,
    this._deleteVoiceNoteUseCase,
  ) : super(const GetVoiceNoteByIdState());

  Future<void> getVoiceNoteById(String id) async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.getVoiceNoteByIdCubitText1,
        ),
      ),
    );

    final Either<Failure, VoiceNoteModel> result =
        await _getVoiceNoteByIdUseCase.execute(id);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.getVoiceNoteByIdCubitText2,
            ),
          ),
        );
      },
      (VoiceNoteModel voiceNote) {
        if (isClosed) return;
        emit(state.copyWith(data: voiceNote, flowState: const ContentState()));
      },
    );
  }

  void updatePlayback({
    bool? isPlaying,
    Duration? currentPosition,
    Duration? totalDuration,
  }) {
    emit(
      state.copyWith(
        isPlaying: isPlaying ?? state.isPlaying,
        currentPosition: currentPosition ?? state.currentPosition,
        totalDuration: totalDuration ?? state.totalDuration,
      ),
    );
  }

  Future<bool> deleteVoiceNote() async {
    final VoiceNoteModel? voiceNote = state.data;
    if (voiceNote == null) return false;
    if (isClosed) return true;

    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.contactProfileCubitText4,
          message: AppStrings.getVoiceNoteByIdCubitText3,
        ),
      ),
    );

    final Either<Failure, void> result = await _deleteVoiceNoteUseCase.execute(
      voiceNote.id,
    );

    return result.fold(
      (Failure failure) {
        if (isClosed) return false;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.contactProfileCubitText6,
            ),
          ),
        );
        return false;
      },
      (_) {
        if (isClosed) return true;
        emit(state.copyWith(isDeleted: true, flowState: const ContentState()));
        return true;
      },
    );
  }
}
