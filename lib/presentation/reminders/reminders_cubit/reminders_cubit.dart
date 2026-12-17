import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/domain/use_case/reminder/get_results_report_use_case.dart';
import 'package:mizan/domain/use_case/reminder/get_today_reminders_use_case.dart';
import 'package:mizan/domain/use_case/reminder/mark_reminder_sent_use_case.dart';
import 'package:mizan/domain/use_case/reminder/skip_reminder_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/reminders_cubit/reminders_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class RemindersCubit extends Cubit<RemindersState> {
  final GetTodayRemindersUseCase _getTodayRemindersUseCase;
  final MarkReminderSentUseCase _markReminderSentUseCase;
  final SkipReminderUseCase _skipReminderUseCase;
  final GetResultsReportUseCase _getResultsReportUseCase;

  RemindersCubit(
    this._getTodayRemindersUseCase,
    this._markReminderSentUseCase,
    this._skipReminderUseCase,
    this._getResultsReportUseCase,
  ) : super(const RemindersState());

  bool _resultsRequested = false;

  // ── قائمة تذكيرات النهاردة ─────────────────────────────────────────────
  Future<void> getTodayQueue({bool silent = false}) async {
    if (isClosed) return;
    if (!silent && state.data == null) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.remindersLoading,
          ),
        ),
      );
    }

    final Either<Failure, List<ReminderQueueItem>> result =
        await _getTodayRemindersUseCase.execute(null);
    if (isClosed) return;

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        // لو عندنا بيانات قديمة نسيبها معروضة بدل شاشة خطأ كاملة
        if (state.data == null) {
          emit(
            state.copyWith(
              flowState: ErrorState(
                StateRendererType.fullScreenErrorState,
                failure.message,
                title: AppStrings.remindersLoadError,
              ),
            ),
          );
        }
      },
      (List<ReminderQueueItem> items) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: items.isEmpty
                ? const EmptyState(AppStrings.remindersEmpty)
                : const ContentState(),
            data: items,
          ),
        );
      },
    );
  }

  // ── تسجيل الإرسال بعد الرجوع من واتساب — optimistic + revert ──────────
  Future<void> markSent(String id) async {
    await _removeFromQueue(
      id,
      () => _markReminderSentUseCase.execute(id),
      AppStrings.remindersMarkSentFailed,
    );
  }

  // ── تخطي التذكير — optimistic + revert ────────────────────────────────
  Future<void> skip(String id, {String? reason}) async {
    await _removeFromQueue(
      id,
      () => _skipReminderUseCase.execute(
        SkipReminderParams(id: id, reason: reason),
      ),
      AppStrings.remindersSkipFailed,
    );
  }

  Future<void> _removeFromQueue(
    String id,
    Future<Either<Failure, void>> Function() action,
    String failureTitle,
  ) async {
    final List<ReminderQueueItem>? currentList = state.data;
    if (currentList == null || state.processingIds.contains(id)) return;

    final int index = currentList.indexWhere(
      (ReminderQueueItem i) => i.id == id,
    );
    if (index == -1) return;
    final ReminderQueueItem removed = currentList[index];

    final List<ReminderQueueItem> optimisticList =
        List<ReminderQueueItem>.from(currentList)..removeAt(index);
    emit(
      state.copyWith(
        data: optimisticList,
        processingIds: <String>{...state.processingIds, id},
        flowState: optimisticList.isEmpty
            ? const EmptyState(AppStrings.remindersEmpty)
            : const ContentState(),
      ),
    );

    final Either<Failure, void> result = await action();
    if (isClosed) return;

    final Set<String> processing = <String>{...state.processingIds}
      ..remove(id);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        final List<ReminderQueueItem> revertedList =
            List<ReminderQueueItem>.from(state.data ?? optimisticList);
        final int insertAt = index <= revertedList.length
            ? index
            : revertedList.length;
        revertedList.insert(insertAt, removed);
        emit(
          state.copyWith(
            data: revertedList,
            processingIds: processing,
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: failureTitle,
            ),
          ),
        );
      },
      (void _) {
        if (isClosed) return;
        emit(state.copyWith(processingIds: processing));
        // تحديث أرقام النتيجة في الخلفية بعد أي إجراء
        getResultsReport(silent: true);
      },
    );
  }

  // ── تقرير نتيجة ميزان (لكارت الهوم) ───────────────────────────────────
  Future<void> getResultsReport({
    String period = 'month',
    bool silent = false,
  }) async {
    if (isClosed) return;
    if (!silent && _resultsRequested && state.resultsPeriod == period) {
      return;
    }
    _resultsRequested = true;

    final Either<Failure, ResultsReport> result =
        await _getResultsReportUseCase.execute(period);
    if (isClosed) return;

    result.fold((Failure failure) {
      // الكارت اختياري في الهوم — الفشل هنا ما يبوظش الشاشة
    }, (ResultsReport report) {
      if (isClosed) return;
      emit(state.copyWith(results: report, resultsPeriod: period));
    });
  }
}
