import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/use_case/reminder/get_monthly_results_report_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/monthly_results_cubit/monthly_results_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class MonthlyResultsCubit extends Cubit<MonthlyResultsState> {
  final GetMonthlyResultsReportUseCase _getMonthlyResultsReportUseCase;

  MonthlyResultsCubit(this._getMonthlyResultsReportUseCase)
    : super(const MonthlyResultsState());

  Future<void> load({int? year, int? month}) async {
    if (isClosed) return;
    final DateTime now = DateTime.now();
    final int targetYear = year ?? (state.year == 0 ? now.year : state.year);
    final int targetMonth =
        month ?? (state.month == 0 ? now.month : state.month);

    emit(
      state.copyWith(
        year: targetYear,
        month: targetMonth,
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.monthlyResultsLoading,
        ),
      ),
    );

    final Either<Failure, MonthlyResultsReport> result =
        await _getMonthlyResultsReportUseCase.execute(
          MonthlyResultsParams(year: targetYear, month: targetMonth),
        );
    if (isClosed) return;

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            data: null,
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.monthlyResultsError,
            ),
          ),
        );
      },
      (MonthlyResultsReport report) {
        if (isClosed) return;
        emit(
          state.copyWith(
            data: report,
            year: report.year == 0 ? targetYear : report.year,
            month: report.month == 0 ? targetMonth : report.month,
            flowState: report.isEmpty
                ? const EmptyState(AppStrings.monthlyResultsEmpty)
                : const ContentState(),
          ),
        );
      },
    );
  }
}
