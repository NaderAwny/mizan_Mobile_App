import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/utils/app_logger.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/auth_session_model/auth_session_model.dart';
import 'package:mizan/domain/use_case/auth/select_user_type_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/select_user_type/select_user_type_cubit/select_user_type_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class SelectUserTypeCubit extends Cubit<SelectUserTypeState> {
  final SelectUserTypeUseCase _usecase;
  SelectUserTypeCubit(this._usecase) : super(const SelectUserTypeState());

  void setSelectedType(String type) {
    emit(state.copyWith(selectedType: type));
  }

  void touchShopName() {
    if (!state.shopNameTouched) emit(state.copyWith(shopNameTouched: true));
  }

  Future<void> selectUserType({
    required String userType,
    String? shopName,
    String? address,
  }) async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.selectUserTypeCubitText1,
          message: AppStrings.selectUserTypeCubitText2,
        ),
      ),
    );
    (await _usecase.execute(
      SelectUserTypeInput(userType, shopName: shopName, address: address),
    )).fold(
      (Failure failure) {
        if (isClosed) return;
        AppLogger.e('selectUserType failure', error: failure.message);
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.selectUserTypeCubitText3,
            ),
          ),
        );
      },
      (AuthSession session) {
        if (isClosed) return;
        emit(state.copyWith(data: session, flowState: const ContentState()));
      },
    );
  }
}
