import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/notification_model/notification_model.dart';
import 'package:mizan/domain/use_case/notification/run_reminders_scan_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/notifications/run_reminders_scan/run_reminders_scan_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class RunRemindersScanCubit extends Cubit<RunRemindersScanState> {
  final RunRemindersScanUseCase _runRemindersScanUseCase;

  RunRemindersScanCubit(this._runRemindersScanUseCase)
    : super(const RunRemindersScanState(flowState: ContentState()));

  Future<void> run() async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          message: AppStrings.runRemindersLoading,
        ),
        isSuccess: false,
      ),
    );

    final Either<Failure, RemindersScanResult> result =
        await _runRemindersScanUseCase.execute(null);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.runRemindersFailed,
            ),
            isSuccess: false,
          ),
        );
      },
      (RemindersScanResult scan) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: const ContentState(),
            isSuccess: true,
            result: scan,
          ),
        );
      },
    );
  }
}
