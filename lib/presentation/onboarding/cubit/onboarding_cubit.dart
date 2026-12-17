import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/data/local/onboarding_local_data_source.dart';
import 'package:mizan/domain/model/onboarding_model/onboarding_model.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'onboarding_state.dart';

@injectable
class OnBoardingCubit extends Cubit<OnBoardingState> {
  OnBoardingCubit([this._localDataSource]) : super(const OnBoardingState());

  final OnboardingLocalDataSource? _localDataSource;

  void init() {
    emit(
      state.copyWith(
        sliders: const <SliderObject>[
          SliderObject(
            image: ImageAssets.onBoardingLogo1,
            title: AppStrings.onBoardingTitle1,
            subTitle: AppStrings.onBoardingSubTitle1,
          ),
          SliderObject(
            image: ImageAssets.onBoardingLogo2,
            title: AppStrings.onBoardingTitle2,
            subTitle: AppStrings.onBoardingSubTitle2,
          ),
          SliderObject(
            image: ImageAssets.onBoardingLogo3,
            title: AppStrings.onBoardingTitle3,
            subTitle: AppStrings.onBoardingSubTitle3,
          ),
        ],
      ),
    );
  }

  Future<void> complete() async {
    final OnboardingLocalDataSource? ds =
        _localDataSource ??
        (getIt.isRegistered<OnboardingLocalDataSource>()
            ? getIt<OnboardingLocalDataSource>()
            : null);
    await ds?.markOnboardingAsSeen();
    if (isClosed) return;
    emit(state.copyWith(completed: true));
  }

  int next() {
    if (isLastPage) return state.currentIndex;
    final int nextIndex = state.currentIndex + 1;
    goToPage(nextIndex);
    return nextIndex;
  }

  int previous() {
    if (isFirstPage) return 0;
    final int prevIndex = state.currentIndex - 1;
    goToPage(prevIndex);
    return prevIndex;
  }

  void goToPage(int index) {
    if (index < 0 || index >= state.sliders.length) return;
    emit(
      state.copyWith(
        currentIndex: index,
        isLast: index == state.sliders.length - 1,
      ),
    );
  }

  bool get isFirstPage => state.currentIndex == 0;
  bool get isLastPage => state.currentIndex == state.sliders.length - 1;

  void skip() {
    if (state.sliders.isEmpty) return;
    final int lastIndex = state.sliders.length - 1;
    goToPage(lastIndex);
  }
}
