import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/domain/use_case/statistic/get_statistics_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';

@injectable
class StatisticsCubit extends Cubit<StatisticsState> {
  final StatisticsUseCase _statisticsUseCase;
  final DailyStatisticsUseCase _dailyStatisticsUseCase;
  final MonthlyStatisticsUseCase _monthlyStatisticsUseCase;
  final DataRefreshManager _dataRefreshManager;
  StreamSubscription<void>? _refreshSubscription;
  int _requestId = 0; // حماية من الـ stale responses

  StatisticsCubit(
    this._statisticsUseCase,
    this._dailyStatisticsUseCase,
    this._monthlyStatisticsUseCase,
    this._dataRefreshManager,
  ) : super(const StatisticsState()) {
    _refreshSubscription = _dataRefreshManager.onTransactionsChangedDebounced
        .listen((_) => refreshSilently());
  }

  /// 'summary' | 'daily' | 'monthly' — محسوب من الـ State، مش field.
  String get selectedMode => state.selectedDate != null
      ? 'daily'
      : (state.isMonthlyMode ? 'monthly' : 'summary');

  // ── helper واحد لكل التحميلات ───────────────────────────────────────────
  Future<void> _load({
    required Future<Either<Failure, StatisticsPageModel>> Function() request,
    required StatisticsState loadingState,
    required String errorTitle,
    required bool silent,
  }) async {
    if (isClosed) return;
    final int requestId = ++_requestId;

    if (!silent || state.data == null) emit(loadingState);

    final Either<Failure, StatisticsPageModel> result = await request();
    if (isClosed || requestId != _requestId) return; // stale → تجاهل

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
              title: errorTitle,
            ),
          ),
        );
      },
      (StatisticsPageModel data) {
        emit(state.copyWith(flowState: const ContentState(), data: data));
      },
    );
  }

  Future<void> getSummaryStatistics({bool silent = false}) {
    return _load(
      request: () => _statisticsUseCase.execute(null),
      loadingState: state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.statsLoadingSummary,
        ),
        selectedDate: null,
        selectedMonthYear: null,
        isMonthlyMode: false,
      ),
      errorTitle: AppStrings.statsErrorSummary,
      silent: silent,
    );
  }

  /// date format: YYYY-MM-DD
  Future<void> getDailyStatistics(
    String date, {
    int? tabIndex,
    bool silent = false,
  }) {
    return _load(
      request: () => _dailyStatisticsUseCase.execute(date),
      loadingState: state.copyWith(
        flowState: LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.statsLoadingDay(date),
        ),
        selectedDate: date,
        selectedMonthYear: null,
        isMonthlyMode: false,
        selectedTabIndex: tabIndex ?? state.selectedTabIndex,
      ),
      errorTitle: AppStrings.statsErrorDay,
      silent: silent,
    );
  }

  Future<void> getMonthlyStatistics(
    String year,
    String month, {
    int? tabIndex,
    bool silent = false,
  }) {
    final String monthStr = month.padLeft(2, '0');
    return _load(
      request: () => _monthlyStatisticsUseCase.execute(
        MonthlyStatisticsInput(year: year, month: monthStr),
      ),
      loadingState: state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.statsLoadingMonth,
        ),
        isMonthlyMode: true,
        selectedMonthYear: '$year-$monthStr',
        selectedDate: null,
        selectedTabIndex: tabIndex ?? state.selectedTabIndex,
      ),
      errorTitle: AppStrings.statsErrorMonth,
      silent: silent,
    );
  }

  void selectTab(int index) {
    if (isClosed) return;
    emit(state.copyWith(selectedTabIndex: index));
  }

  void changeMonthMode(bool isMonthly) {
    if (isMonthly) {
      final DateTime now = DateTime.now();
      getMonthlyStatistics(now.year.toString(), now.month.toString());
    } else {
      getSummaryStatistics();
    }
  }

  void changeSelectedDate(String date) => getDailyStatistics(date);

  // ── reload بدون تكرار ───────────────────────────────────────────────────
  void _reload({required bool silent}) {
    if (isClosed) return;
    final String? date = state.selectedDate;
    if (date != null) {
      getDailyStatistics(date, silent: silent);
      return;
    }
    final String? monthYear = state.selectedMonthYear;
    if (state.isMonthlyMode && monthYear != null) {
      final List<String> parts = monthYear.split('-');
      if (parts.length == 2) {
        getMonthlyStatistics(parts[0], parts[1], silent: silent);
        return;
      }
    }
    getSummaryStatistics(silent: silent);
  }

  void refreshSilently() => _reload(silent: true);

  void retry() => _reload(silent: false);

  @override
  Future<void> close() {
    _refreshSubscription?.cancel();
    return super.close();
  }
}
