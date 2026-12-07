import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/domain/use_case/contact/create_contact_use_case.dart';
import 'package:mizan/domain/use_case/contact/update_contact_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/customers/contact_form_cubit/contact_form_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class ContactFormCubit extends Cubit<ContactFormState> {
  final CreateContactUseCase _createContactUseCase;
  final UpdateContactUseCase _updateContactUseCase;

  Contact? _initialContact;

  ContactFormCubit(this._createContactUseCase, this._updateContactUseCase)
    : super(const ContactFormState());

  void init(Contact? contact) {
    _initialContact = contact;
    emit(
      state.copyWith(
        isEditMode: contact != null,
        isVip: contact?.isVip ?? false,
        flowState: const ContentState(),
      ),
    );
  }

  void toggleVip(bool val) => emit(state.copyWith(isVip: val));

  bool _isLettersOnly(String str) {
    // Allows Arabic characters, English letters, and spaces
    final RegExp letterRegex = RegExp(r'^[\p{L}\s]+$', unicode: true);
    return letterRegex.hasMatch(str.trim());
  }

  Future<void> submit({
    required String name,
    required String phoneNumber,
    String? notes,
    bool isVip = false,
    String contactEmail = '',
  }) async {
    final String trimmedName = name.trim();
    final String trimmedPhone = phoneNumber.trim();

    if (trimmedName.isEmpty) {
      if (state.flowState is ErrorState) {
        emit(state.copyWith(flowState: const ContentState()));
      }
      emit(
        state.copyWith(
          flowState: const ErrorState(
            StateRendererType.popupErrorState,
            AppStrings.contactFormCubitText1,
            title: AppStrings.contactFormCubitText2,
          ),
        ),
      );
      return;
    }

    if (!_isLettersOnly(trimmedName)) {
      if (state.flowState is ErrorState) {
        emit(state.copyWith(flowState: const ContentState()));
      }
      emit(
        state.copyWith(
          flowState: const ErrorState(
            StateRendererType.popupErrorState,
            AppStrings.nameLettersOnly,
            title: AppStrings.contactFormCubitText3,
          ),
        ),
      );
      return;
    }

    if (trimmedPhone.isEmpty) {
      if (state.flowState is ErrorState) {
        emit(state.copyWith(flowState: const ContentState()));
      }
      emit(
        state.copyWith(
          flowState: const ErrorState(
            StateRendererType.popupErrorState,
            AppStrings.contactFormCubitText4,
            title: AppStrings.contactFormCubitText2,
          ),
        ),
      );
      return;
    }

    emit(
      state.copyWith(
        flowState: LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.loading,
          message: _initialContact == null
              ? AppStrings.contactFormCubitText5
              : AppStrings.contactFormCubitText6,
        ),
      ),
    );

    if (_initialContact == null) {
      // Create Contact
      final Either<Failure, Contact> result = await _createContactUseCase
          .execute(
            CreateContactInput(
              trimmedName,
              trimmedPhone,
              notes?.trim(),
              isVip,
              contactEmail.trim(),
            ),
          );

      result.fold(
        (Failure failure) {
          if (isClosed) return;
          emit(
            state.copyWith(
              flowState: ErrorState(
                StateRendererType.popupErrorState,
                failure.message,
                title: AppStrings.contactFormCubitText7,
              ),
            ),
          );
        },
        (Contact contact) {
          if (isClosed) return;
          emit(
            state.copyWith(
              savedContact: contact,
              isActionSuccess: true,
              flowState: const ContentState(),
            ),
          );
        },
      );
    } else {
      // Update Contact (Full body)
      final Either<Failure, Contact> result = await _updateContactUseCase
          .execute(
            UpdateContactInput(
              _initialContact!.id,
              trimmedName,
              trimmedPhone,
              notes?.trim(),
              isVip,
              contactEmail.trim(),
            ),
          );

      result.fold(
        (Failure failure) {
          if (isClosed) return;
          emit(
            state.copyWith(
              flowState: ErrorState(
                StateRendererType.popupErrorState,
                failure.message,
                title: AppStrings.contactFormCubitText8,
              ),
            ),
          );
        },
        (Contact contact) {
          if (isClosed) return;
          emit(
            state.copyWith(
              savedContact: contact,
              isActionSuccess: true,
              flowState: const ContentState(),
            ),
          );
        },
      );
    }
  }
}
