import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/voice_note_model/voice_note_model.dart';
import 'package:mizan/domain/use_case/voice_note/get_list_voice_notes_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/voice_note/get_voice_note_cubit/get_voice_note_state.dart';

@injectable
class GetListVoiceNotesCubit extends Cubit<GetListVoiceNotesState> {
  final GetListVoiceNotesUseCase _getListVoiceNotesUseCase;

  GetListVoiceNotesCubit(this._getListVoiceNotesUseCase)
    : super(const GetListVoiceNotesState());

  int currentPage = 1;
  final int pageSize = 20;

  Future<void> getListVoiceNotes() async {
    currentPage = 1;
    final bool isInitialLoad = state.data == null;

    if (isInitialLoad) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.getVoiceNoteCubitText1,
          ),
          hasMore: true,
        ),
      );
    } else {
      emit(state.copyWith(hasMore: true));
    }

    final Either<Failure, VoiceNotesPage> result =
        await _getListVoiceNotesUseCase.execute(
          GetListVoiceNotesParams(page: 1, pageSize: pageSize),
        );

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.getVoiceNoteCubitText2,
            ),
          ),
        );
      },
      (VoiceNotesPage page) {
        if (isClosed) return;
        currentPage = page.page;
        emit(
          state.copyWith(
            flowState: page.items.isEmpty
                ? const EmptyState(AppStrings.getVoiceNoteCubitText3)
                : const ContentState(),
            data: page.items,
            hasMore: page.hasNextPage,
          ),
        );
      },
    );
  }

  Future<void> loadMoreVoiceNotes() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));
    final int nextPage = currentPage + 1;

    final Either<Failure, VoiceNotesPage> result =
        await _getListVoiceNotesUseCase.execute(
          GetListVoiceNotesParams(page: nextPage, pageSize: pageSize),
        );

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(state.copyWith(isLoadingMore: false));
      },
      (VoiceNotesPage page) {
        if (isClosed) return;
        currentPage = nextPage;
        final List<VoiceNoteModel> currentItems =
            state.data ?? <VoiceNoteModel>[];
        emit(
          state.copyWith(
            data: <VoiceNoteModel>[...currentItems, ...page.items],
            isLoadingMore: false,
            hasMore: page.hasNextPage,
          ),
        );
      },
    );
  }

  void changeFilter(int index) {
    if (state.selectedFilterIndex == index) return;
    emit(state.copyWith(selectedFilterIndex: index));
  }

  void onSearchChanged(String query) {
    if (state.searchQuery == query) return;
    emit(state.copyWith(searchQuery: query));
  }

  void updatePlayback({
    String? currentlyPlayingId,
    double? playbackProgress,
    Duration? currentPosition,
    Duration? currentAudioDuration,
    bool clearPlayingId = false,
  }) {
    emit(
      state.copyWith(
        currentlyPlayingId: clearPlayingId
            ? null
            : (currentlyPlayingId ?? state.currentlyPlayingId),
        playbackProgress: playbackProgress ?? state.playbackProgress,
        currentPosition: currentPosition ?? state.currentPosition,
        currentAudioDuration:
            currentAudioDuration ?? state.currentAudioDuration,
      ),
    );
  }
}
