import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/services/raas_settings_service.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:mizan/domain/use_case/raas/get_team_overview_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';

class TeamOverviewState {
  final FlowState flowState;
  final TeamOverview? overview;
  final TeamMode mode;
  final AutopilotLimits limits;

  const TeamOverviewState({
    this.flowState = const ContentState(),
    this.overview,
    this.mode = TeamMode.assistant,
    this.limits = const AutopilotLimits(),
  });

  TeamOverviewState copyWith({
    FlowState? flowState,
    TeamOverview? overview,
    TeamMode? mode,
    AutopilotLimits? limits,
  }) {
    return TeamOverviewState(
      flowState: flowState ?? this.flowState,
      overview: overview ?? this.overview,
      mode: mode ?? this.mode,
      limits: limits ?? this.limits,
    );
  }
}

class TeamOverviewCubit extends Cubit<TeamOverviewState> {
  final GetTeamOverviewUseCase _getTeamOverviewUseCase;
  final RaasSettingsService _settings;

  TeamOverviewCubit(this._getTeamOverviewUseCase, this._settings)
      : super(
          TeamOverviewState(
            mode: _settings.mode,
            limits: _settings.limits,
          ),
        );

  Future<void> load() async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
        ),
      ),
    );
    final result = await _getTeamOverviewUseCase.execute();
    result.fold(
      (failure) {
        // حتى لو الباك إند لسه مش جاهز، الشاشة تعرض الوكلاء الخمسة
        // بحالة انتظار بدل شاشة فاضية، مع رسالة الخطأ.
        emit(
          state.copyWith(
            overview: const TeamOverview(),
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
            ),
          ),
        );
      },
      (TeamOverview overview) {
        emit(
          state.copyWith(
            overview: overview,
            flowState: const ContentState(),
          ),
        );
      },
    );
  }

  Future<void> setMode(TeamMode mode) async {
    await _settings.setMode(mode);
    emit(state.copyWith(mode: mode));
  }

  Future<void> setLimits(AutopilotLimits limits) async {
    await _settings.setLimits(limits);
    emit(state.copyWith(limits: limits));
  }
}
