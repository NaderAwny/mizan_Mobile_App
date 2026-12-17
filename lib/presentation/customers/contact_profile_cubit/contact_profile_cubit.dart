import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/domain/use_case/contact/delete_contact_use_case.dart';
import 'package:mizan/domain/use_case/contact/get_contact_profile_use_case.dart';
import 'package:mizan/domain/use_case/contact/set_whatsapp_opt_in_contact_use_case.dart';
import 'package:mizan/domain/use_case/contact/toggle_vip_contact_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/customers/contact_profile_cubit/contact_profile_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class ContactProfileCubit extends Cubit<ContactProfileState> {
  final GetContactProfileUseCase _getContactProfileUseCase;
  final ToggleVipContactUseCase _toggleVipContactUseCase;
  final DeleteContactUseCase _deleteContactUseCase;
  final SetWhatsAppOptInContactUseCase _setWhatsAppOptInContactUseCase;

  ContactProfileCubit(
    this._getContactProfileUseCase,
    this._toggleVipContactUseCase,
    this._deleteContactUseCase,
    this._setWhatsAppOptInContactUseCase,
  ) : super(const ContactProfileState());

  Future<void> getProfile(String contactId) async {
    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.contactProfileCubitText1,
        ),
      ),
    );

    final Either<Failure, ContactProfile> result =
        await _getContactProfileUseCase.execute(contactId);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.contactProfileCubitText2,
            ),
          ),
        );
      },
      (ContactProfile profile) {
        if (isClosed) return;
        final List<ContactTransaction> sortedTransactions =
            List<ContactTransaction>.from(profile.transactions)..sort(
              (ContactTransaction a, ContactTransaction b) =>
                  (tryParseServerTime(b.transactionDate) ??
                          DateTime.fromMillisecondsSinceEpoch(0))
                      .compareTo(
                        tryParseServerTime(a.transactionDate) ??
                            DateTime.fromMillisecondsSinceEpoch(0),
                      ),
            );
        emit(
          state.copyWith(
            data: profile.copyWith(transactions: sortedTransactions),
            flowState: const ContentState(),
          ),
        );
      },
    );
  }

  Future<void> toggleVip() async {
    final ContactProfile? profile = state.data;
    if (profile == null) return;

    final ContactProfile updatedProfile = profile.copyWith(
      isVip: !profile.isVip,
    );

    emit(state.copyWith(data: updatedProfile));

    final Either<Failure, Contact> result = await _toggleVipContactUseCase
        .execute(profile.contactId);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        // Revert
        emit(
          state.copyWith(
            data: profile,
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.contactProfileCubitText3,
            ),
          ),
        );
      },
      (Contact updatedContact) {
        if (isClosed) return;
        emit(
          state.copyWith(
            data: profile.copyWith(
              contactId: updatedContact.id,
              contactName: updatedContact.name,
              phoneNumber: updatedContact.phoneNumber,
              contactEmail: updatedContact.contactEmail,
              isVip: updatedContact.isVip,
              whatsAppOptIn: updatedContact.whatsAppOptIn,
              whatsAppOptInAt: updatedContact.whatsAppOptInAt,
            ),
          ),
        );
      },
    );
  }

  Future<void> setWhatsAppOptIn(bool optIn) async {
    final ContactProfile? profile = state.data;
    if (profile == null || state.isUpdatingWhatsAppOptIn) return;
    if (profile.whatsAppOptIn == optIn) return;

    emit(
      state.copyWith(
        data: profile.copyWith(whatsAppOptIn: optIn),
        isUpdatingWhatsAppOptIn: true,
      ),
    );

    final Either<Failure, Contact> result =
        await _setWhatsAppOptInContactUseCase.execute(
          SetWhatsAppOptInParams(id: profile.contactId, optIn: optIn),
        );

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        // Revert
        emit(
          state.copyWith(
            data: profile,
            isUpdatingWhatsAppOptIn: false,
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.whatsAppOptInFailed,
            ),
          ),
        );
      },
      (Contact updatedContact) {
        if (isClosed) return;
        emit(
          state.copyWith(
            data: profile.copyWith(
              whatsAppOptIn: updatedContact.whatsAppOptIn,
              whatsAppOptInAt: updatedContact.whatsAppOptInAt,
            ),
            isUpdatingWhatsAppOptIn: false,
          ),
        );
      },
    );
  }

  Future<bool> deleteContact() async {
    final ContactProfile? profile = state.data;
    if (profile == null) return false;

    emit(
      state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.popupLoadingState,
          title: AppStrings.contactProfileCubitText4,
          message: AppStrings.contactProfileCubitText5,
        ),
      ),
    );

    final Either<Failure, void> result = await _deleteContactUseCase.execute(
      profile.contactId,
    );

    return result.fold(
      (Failure failure) {
        if (isClosed) return false;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.contactProfileCubitText6,
            ),
          ),
        );
        return false;
      },
      (_) {
        if (isClosed) return true;
        emit(state.copyWith(isDeleted: true, flowState: const ContentState()));
        return true;
      },
    );
  }
}
