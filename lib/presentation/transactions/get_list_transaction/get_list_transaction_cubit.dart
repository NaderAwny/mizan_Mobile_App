import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/get_list_transactions_model/get_list_transactions_model.dart';
import 'package:mizan/domain/use_case/transaction/get_list_transaction_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_state.dart';

@injectable
class GetListTransactionCubit extends Cubit<GetListTransactionState> {
  final GetListTransactionsUseCase _getListTransactionsUseCase;
  final DataRefreshManager _dataRefreshManager;
  StreamSubscription<void>? _refreshSubscription;
  Timer? _debounceTimer;
  int _requestId = 0; // حماية من الـ stale responses بين refresh و loadMore

  final int pageSize = 20;

  /// للتوافق مع أي كود بيقراه — القيمة الفعلية في الـ State.
  int get currentPage => state.currentPage;

  GetListTransactionCubit(
    this._getListTransactionsUseCase,
    this._dataRefreshManager,
  ) : super(const GetListTransactionState()) {
    _refreshSubscription = _dataRefreshManager.onTransactionsChangedDebounced
        .listen((_) => getListTransactions(silent: true));
  }

  List<GetListTransactionsModel> _sortDescending(
    List<GetListTransactionsModel> items,
  ) {
    final List<GetListTransactionsModel> sorted =
        List<GetListTransactionsModel>.from(items)
          ..sort(
            (GetListTransactionsModel a, GetListTransactionsModel b) =>
                effectiveTransactionTime(b.transactionDate, b.createdAt)
                    .compareTo(
                      effectiveTransactionTime(a.transactionDate, a.createdAt),
                    ),
          );
    return sorted;
  }

  List<Object> _buildGroupedRows(
    List<GetListTransactionsModel> sortedTx,
    String rawQuery,
  ) {
    final String searchQuery = rawQuery.trim().toLowerCase();
    final Iterable<GetListTransactionsModel> visible = searchQuery.isEmpty
        ? sortedTx
        : sortedTx.where((GetListTransactionsModel tx) {
            return tx.contactName.toLowerCase().contains(searchQuery) ||
                tx.id.toLowerCase().contains(searchQuery) ||
                tx.type.toLowerCase().contains(searchQuery) ||
                tx.amount.toString().contains(searchQuery) ||
                tx.paymentMethod.toLowerCase().contains(searchQuery);
          });

    final Map<String, List<GetListTransactionsModel>> grouped =
        <String, List<GetListTransactionsModel>>{};
    for (final GetListTransactionsModel tx in visible) {
      final String headerKey = _getDateGroupKey(
        tx.transactionDate.isNotEmpty ? tx.transactionDate : tx.createdAt,
      );
      grouped
          .putIfAbsent(headerKey, () => <GetListTransactionsModel>[])
          .add(tx);
    }

    final List<Object> flatRows = <Object>[];
    for (final String dateKey in grouped.keys) {
      flatRows.add(dateKey);
      flatRows.addAll(grouped[dateKey]!);
    }
    return flatRows;
  }

  String _getDateGroupKey(String rawDate) {
    if (rawDate.isEmpty) return AppStrings.txGroupPrevious;
    try {
      final DateTime dt = parseServerTime(rawDate);
      final DateTime now = DateTime.now();
      final DateTime today = DateTime(now.year, now.month, now.day);
      final DateTime txDay = DateTime(dt.year, dt.month, dt.day);

      final String dayName = AppStrings.daysArabic[dt.weekday - 1];
      final String monthName = AppStrings.monthsArabic[dt.month - 1];

      if (txDay == today) {
        return AppStrings.txGroupToday(dayName, dt.day, monthName);
      } else if (txDay == today.subtract(const Duration(days: 1))) {
        return AppStrings.txGroupYesterday(dayName, dt.day, monthName);
      } else {
        return AppStrings.txGroupDate(dayName, dt.day, monthName, dt.year);
      }
    } catch (_) {
      return rawDate;
    }
  }

  Future<void> getListTransactions({
    String? type,
    String? contactId,
    String? dateFrom,
    String? dateTo,
    bool silent = false,
  }) async {
    if (isClosed) return;
    final int requestId = ++_requestId;
    final bool isInitialLoad = state.data == null;

    final String? targetType = type ?? state.type;
    final String? targetContactId = contactId ?? state.contactId;
    final String? targetDateFrom = dateFrom ?? state.dateFrom;
    final String? targetDateTo = dateTo ?? state.dateTo;

    emit(
      state.copyWith(
        flowState: isInitialLoad
            ? const LoadingState(
                stateRendererType: StateRendererType.fullScreenLoadingState,
                title: AppStrings.loading,
                message: AppStrings.txListLoading,
              )
            : state.flowState,
        type: targetType,
        contactId: targetContactId,
        dateFrom: targetDateFrom,
        dateTo: targetDateTo,
        hasMore: true,
        isLoadingMore: false,
        currentPage: 1,
      ),
    );

    final Either<Failure, GetListTransactionsPage> result =
        await _getListTransactionsUseCase.execute(
          GetListTransactionsParams(
            page: 1,
            pageSize: pageSize,
            contactId: targetContactId,
            type: targetType,
            dateFrom: targetDateFrom,
            dateTo: targetDateTo,
          ),
        );
    if (isClosed || requestId != _requestId) return; // stale → تجاهل

    result.fold(
      (Failure failure) {
        // refresh صامت وفي داتا ظاهرة → متبوّظش الشاشة.
        if (silent && state.data != null) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.txListLoadError,
            ),
          ),
        );
      },
      (GetListTransactionsPage page) {
        final List<GetListTransactionsModel> sortedItems = _sortDescending(
          page.items,
        );
        emit(
          state.copyWith(
            flowState: sortedItems.isEmpty
                ? const EmptyState(AppStrings.noTransactionsTitle)
                : const ContentState(),
            data: sortedItems,
            groupedRows: _buildGroupedRows(sortedItems, state.searchQuery),
            hasMore: page.hasNextPage,
            currentPage: page.page,
          ),
        );
      },
    );
  }

  void searchTransactions(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (isClosed) return;
      final String trimmed = query.trim();
      emit(
        state.copyWith(
          searchQuery: trimmed,
          groupedRows: _buildGroupedRows(
            state.data ?? const <GetListTransactionsModel>[],
            trimmed,
          ),
        ),
      );
    });
  }

  void selectFilter(int index, String? type) {
    if (isClosed) return;
    emit(state.copyWith(selectedFilterIndex: index, type: type));
    getListTransactions(type: type);
  }

  void changeFilterType(String? type) {
    if (isClosed) return;
    emit(state.copyWith(type: type));
    getListTransactions(type: type);
  }

  Future<void> loadMoreTransactions() async {
    if (isClosed || state.isLoadingMore || !state.hasMore) return;

    final int requestId = _requestId; // لو حصل refresh بعدها، الرد ده يتجاهل
    emit(state.copyWith(isLoadingMore: true));
    final int nextPage = state.currentPage + 1;

    final Either<Failure, GetListTransactionsPage> result =
        await _getListTransactionsUseCase.execute(
          GetListTransactionsParams(
            page: nextPage,
            pageSize: pageSize,
            contactId: state.contactId,
            type: state.type,
            dateFrom: state.dateFrom,
            dateTo: state.dateTo,
          ),
        );
    if (isClosed || requestId != _requestId) return;

    result.fold(
      (Failure failure) {
        emit(state.copyWith(isLoadingMore: false));
      },
      (GetListTransactionsPage page) {
        final List<GetListTransactionsModel> currentItems =
            state.data ?? <GetListTransactionsModel>[];
        final List<GetListTransactionsModel> updatedItems = _sortDescending(
          <GetListTransactionsModel>[...currentItems, ...page.items],
        );
        emit(
          state.copyWith(
            data: updatedItems,
            groupedRows: _buildGroupedRows(updatedItems, state.searchQuery),
            isLoadingMore: false,
            hasMore: page.hasNextPage,
            currentPage: nextPage,
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _debounceTimer?.cancel();
    _refreshSubscription?.cancel();
    return super.close();
  }
}
