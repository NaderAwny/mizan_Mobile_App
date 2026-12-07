import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/get_profile_model/get_profile_model.dart';
import 'package:mizan/domain/use_case/profile/get_profile_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/get_profile/cubit/get_profile_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class GetProfileCubit extends Cubit<GetProfileState> {
  final GetProfileUsecase _getProfileUsecase;
  Future<void>? _inFlight; // أي استدعاء أثناء التحميل يستنى نفس الـ Future

  GetProfileCubit(this._getProfileUsecase) : super(const GetProfileState());

  void reset() {
    if (!isClosed) {
      emit(const GetProfileState());
    }
  }

  Future<void> getProfile({bool silent = false}) {
    if (isClosed) return Future<void>.value();
    return _inFlight ??= _fetch(
      silent: silent,
    ).whenComplete(() => _inFlight = null);
  }

  Future<void> _fetch({required bool silent}) async {
    if (!silent || state.data == null) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.profileLoading,
          ),
        ),
      );
    }

    final Either<Failure, GetProfileModel> result = await _getProfileUsecase
        .execute(null);
    if (isClosed) return;

    result.fold(
      (Failure failure) {
        if (silent && state.data != null) {
          if (state.flowState is LoadingState) {
            emit(state.copyWith(flowState: const ContentState()));
          }
          return;
        }
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.profileLoadError,
            ),
          ),
        );
      },
      (GetProfileModel profile) {
        emit(state.copyWith(data: profile, flowState: const ContentState()));
      },
    );
  }
}
