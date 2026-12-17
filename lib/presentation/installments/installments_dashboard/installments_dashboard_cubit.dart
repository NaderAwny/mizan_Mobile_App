import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/installments_dashboard_model/installments_dashboard_model.dart';
import 'package:mizan/domain/use_case/installment/get_installments_dashboard_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/installments/installments_dashboard/installments_dashboard_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class InstallmentsDashboardCubit extends Cubit<InstallmentsDashboardState> {
  final GetInstallmentsDashboardUseCase _getInstallmentsDashboardUseCase;

  InstallmentsDashboardCubit(this._getInstallmentsDashboardUseCase)
    : super(const InstallmentsDashboardState());

  Future<void> getInstallmentsDashboard() async {
    // أول تحميل فقط بنعرض Loading كامل، والـ refresh بيفضل عارض الداتا القديمة
    if (state.data == null) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.installmentsDashboardCubitText1,
          ),
        ),
      );
    }

    final Either<Failure, InstallmentsDashboardModel> result =
        await _getInstallmentsDashboardUseCase.execute(null);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.installmentsDashboardCubitText2,
            ),
          ),
        );
      },
      (InstallmentsDashboardModel dashboard) {
        if (isClosed) return;
        emit(
          state.copyWith(
            data: dashboard,
            flowState: dashboard.plans.isEmpty
                ? const EmptyState(AppStrings.noActivePlans)
                : const ContentState(),
          ),
        );
      },
    );
  }
}
