import 'package:dartz/dartz.dart';
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/domain/use_case/contact/delete_contact_use_case.dart';
import 'package:mizan/domain/use_case/contact/get_contacts_use_case.dart';
import 'package:mizan/domain/use_case/contact/get_vip_contacts_use_case.dart';
import 'package:mizan/domain/use_case/contact/toggle_vip_contact_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/customers/contacts_cubit/contacts_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@injectable
class ContactsCubit extends Cubit<ContactsState> {
  final GetContactsUseCase _getContactsUseCase;
  final GetVipContactsUseCase _getVipContactsUseCase;
  final ToggleVipContactUseCase _toggleVipContactUseCase;
  final DeleteContactUseCase _deleteContactUseCase;

  ContactsCubit(
    this._getContactsUseCase,
    this._getVipContactsUseCase,
    this._toggleVipContactUseCase,
    this._deleteContactUseCase,
  ) : super(const ContactsState());

  int currentPage = 1;
  final int pageSize = 20;
  Timer? _debounceTimer;

  List<Object> _buildFlatRows(List<Contact> contacts) {
    final Map<String, List<Contact>> map = <String, List<Contact>>{};
    for (final Contact contact in contacts) {
      final String name = contact.name.trim();
      final String letter = name.isNotEmpty
          ? name.substring(0, 1)
          : AppStrings.contactsCubitText1;
      map.putIfAbsent(letter, () => <Contact>[]).add(contact);
    }
    final List<String> sortedLetters = map.keys.toList()..sort();
    final List<Object> rows = <Object>[];
    for (final String letter in sortedLetters) {
      rows.add(letter);
      rows.addAll(map[letter]!);
    }
    return rows;
  }

  Future<void> getContacts({String? search, bool? isVipOnly}) async {
    currentPage = 1;
    final bool vipFilter = isVipOnly ?? state.isVipOnly;
    final String query = search ?? state.searchQuery;

    final bool isInitialLoad = state.data == null && query.isEmpty;

    if (isInitialLoad) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.contactsCubitText2,
          ),
          isVipOnly: vipFilter,
          searchQuery: query,
          hasMore: true,
        ),
      );
    } else {
      emit(
        state.copyWith(isVipOnly: vipFilter, searchQuery: query, hasMore: true),
      );
    }

    final Either<Failure, ContactsPage> result = vipFilter
        ? await _getVipContactsUseCase.execute(
            GetVipContactsInput(page: currentPage, pageSize: pageSize),
          )
        : await _getContactsUseCase.execute(
            GetContactsInput(
              page: currentPage,
              pageSize: pageSize,
              search: query.isEmpty ? null : query,
            ),
          );

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.contactsCubitText3,
            ),
          ),
        );
      },
      (ContactsPage page) {
        if (isClosed) return;
        emit(
          state.copyWith(
            data: page.items,
            flatRows: _buildFlatRows(page.items),
            flowState: page.items.isEmpty
                ? const EmptyState(AppStrings.noContactsYet)
                : const ContentState(),
            hasMore: currentPage < page.totalPages,
          ),
        );
      },
    );
  }

  Future<void> loadMoreContacts() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));
    final int nextPage = currentPage + 1;

    final Either<Failure, ContactsPage> result = state.isVipOnly
        ? await _getVipContactsUseCase.execute(
            GetVipContactsInput(page: nextPage, pageSize: pageSize),
          )
        : await _getContactsUseCase.execute(
            GetContactsInput(
              page: nextPage,
              pageSize: pageSize,
              search: state.searchQuery.isEmpty ? null : state.searchQuery,
            ),
          );

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(state.copyWith(isLoadingMore: false));
      },
      (ContactsPage page) {
        if (isClosed) return;
        currentPage = nextPage;
        final List<Contact> currentItems = state.data ?? <Contact>[];
        final List<Contact> updatedItems = <Contact>[
          ...currentItems,
          ...page.items,
        ];
        emit(
          state.copyWith(
            data: updatedItems,
            flatRows: _buildFlatRows(updatedItems),
            isLoadingMore: false,
            hasMore: currentPage < page.totalPages,
          ),
        );
      },
    );
  }

  void searchContacts(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 400), () {
      getContacts(search: query);
    });
  }

  void setVipFilter(bool isVipOnly) {
    if (state.isVipOnly == isVipOnly) return;
    getContacts(isVipOnly: isVipOnly);
  }

  Future<void> toggleVip(String contactId) async {
    final List<Contact>? currentList = state.data;
    if (currentList == null || currentList.isEmpty) return;

    final int index = currentList.indexWhere((Contact c) => c.id == contactId);
    if (index == -1) return;

    final Contact originalContact = currentList[index];
    final Contact updatedContact = originalContact.copyWith(
      isVip: !originalContact.isVip,
    );

    final List<Contact> optimisticList = List<Contact>.from(currentList);
    optimisticList[index] = updatedContact;
    emit(
      state.copyWith(
        data: optimisticList,
        flatRows: _buildFlatRows(optimisticList),
      ),
    );

    final Either<Failure, Contact> result = await _toggleVipContactUseCase
        .execute(contactId);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        // Revert to original
        final List<Contact> revertedList = List<Contact>.from(
          state.data ?? optimisticList,
        );
        final int revIndex = revertedList.indexWhere(
          (Contact c) => c.id == contactId,
        );
        if (revIndex != -1) {
          revertedList[revIndex] = originalContact;
        }
        emit(
          state.copyWith(
            data: revertedList,
            flatRows: _buildFlatRows(revertedList),
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.contactProfileCubitText3,
            ),
          ),
        );
      },
      (Contact serverContact) {
        if (isClosed) return;
        final List<Contact> confirmedList = List<Contact>.from(
          state.data ?? optimisticList,
        );
        final int confirmedIndex = confirmedList.indexWhere(
          (Contact c) => c.id == contactId,
        );
        if (confirmedIndex != -1) {
          confirmedList[confirmedIndex] = serverContact;
        }
        emit(
          state.copyWith(
            data: confirmedList,
            flatRows: _buildFlatRows(confirmedList),
          ),
        );
      },
    );
  }

  Future<bool> deleteContact(String contactId) async {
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
      contactId,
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
        final List<Contact> updatedList = (state.data ?? <Contact>[])
            .where((Contact c) => c.id != contactId)
            .toList();
        emit(
          state.copyWith(
            data: updatedList,
            flatRows: _buildFlatRows(updatedList),
            flowState: updatedList.isEmpty
                ? const EmptyState(AppStrings.noContactsYet)
                : const ContentState(),
          ),
        );
        return true;
      },
    );
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    return super.close();
  }
}
