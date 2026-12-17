// ignore_for_file: body_might_complete_normally_nullable
import 'package:emails_validator/emails_validator.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/utils/app_logger.dart';
import 'package:mizan/app/utils/function.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/data/request/register_request/register_request.dart';
import 'package:mizan/domain/model/register_model/register_model.dart';
import 'package:mizan/domain/use_case/auth/register_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/register/cubit/register_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase registerUseCase;
  RegisterCubit(this.registerUseCase) : super(const RegisterState());

  void register() async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.registerCubitText1,
          message: AppStrings.registerCubitText2,
        ),
      ),
    );

    (await registerUseCase.execute(
      RegisterRequest(
        email: state.email,
        firstName: state.firstName,
        lastName: state.lastName,
      ),
    )).fold(
      (Failure failure) {
        if (isClosed) return;
        // left -> failure
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.registerCubitText3,
            ),
          ),
        );
        AppLogger.e('register failure', error: failure.message);
      },
      (RegisterModel data) {
        if (isClosed) return;
        // right -> data (success)
        emit(
          state.copyWith(
            flowState: const ContentState(),
            registerSuccess: true,
          ),
        );
      },
    );
  }

  void resetSuccess() {
    emit(
      state.copyWith(registerSuccess: false, flowState: const ContentState()),
    );
  }

  void touchFirstName() {
    if (!state.firstNameTouched) emit(state.copyWith(firstNameTouched: true));
  }

  void touchLastName() {
    if (!state.lastNameTouched) emit(state.copyWith(lastNameTouched: true));
  }

  void touchEmail() {
    if (!state.emailTouched) emit(state.copyWith(emailTouched: true));
  }

  void setEmail(String email) {
    final bool valid = isEmailValid(email);
    final RegisterState newState = state.copyWith(
      email: email,
      isEmailValid: valid,
      registerSuccess: false,
    );
    emit(
      newState.copyWith(
        email: email,
        firstName: newState.firstName,
        lastName: newState.lastName,
        registerSuccess: false,
        isEmailValid: isEmailValid(email),
        isAllValid: validateAllInputs(
          email,
          newState.firstName,
          newState.lastName,
        ),
      ),
    );
  }

  void setFirstName(String firstName) {
    final bool valid = validateFirstName(firstName);
    emit(
      state.copyWith(
        firstName: firstName,
        registerSuccess: false,
        isFirstNameValid: valid,
        isAllValid: validateAllInputs(state.email, firstName, state.lastName),
        email: state.email,
        lastName: state.lastName,
      ),
    );
  }

  void setLastName(String lastName) {
    final bool valid = validateLastName(lastName);
    emit(
      state.copyWith(
        lastName: lastName,
        registerSuccess: false,
        isLastNameValid: valid,
        isAllValid: validateAllInputs(state.email, state.firstName, lastName),
        email: state.email,
        firstName: state.firstName,
      ),
    );
  }

  bool isEmailValid(String email) {
    return EmailsValidator.validate(email);
  }

  bool validateFirstName(String firstName) {
    if (isValidName(firstName)) {
      return true;
    }
    return false;
  }

  bool validateLastName(String lastName) {
    if (isValidName(lastName)) {
      return true;
    }
    return false;
  }

  bool validateAllInputs(String email, String firstName, String lastName) {
    return isEmailValid(email) &&
        validateFirstName(firstName) &&
        validateLastName(lastName);
  }
}
