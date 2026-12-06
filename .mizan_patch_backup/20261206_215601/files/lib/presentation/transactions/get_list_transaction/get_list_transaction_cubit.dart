import 'package:dartz/dartz.dart';
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/data_refresh_manager.dart';
import 'package:mizan/app/date_utils.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/get_list_transactions_model.dart';
import 'package:mizan/domain/use_case/get_list_transaction_use_case.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/transactions/get_list_transaction/get_list_transaction_state.dart';

@injectable
class GetListTransactionCubit extends Cubit<GetListTransactionState> {
  final GetListTransactionsUseCase _getListTransactionsUseCase;
  final DataRefreshManager _dataRefreshManager;
  StreamSubscription<void>? _refreshSubscription;

  GetListTransactionCubit(
    this._getListTransactionsUseCase,
    this._dataRefreshManager,
  ) : super(const GetListTransactionState()) {
    _refreshSubscription = _dataRefreshManager.onTransactionsChanged.listen((
      _,
    ) {
      if (!isClosed) getListTransactions();
    });
  }

  int currentPage = 1;
  final int pageSize = 20;
  Timer? _debounceTimer;

  static const List<String> _daysArabic = <String>[
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  static const List<String> _monthsArabic = <String>[
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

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
    if (rawDate.isEmpty) return 'معاملات سابقة';
    try {
      final DateTime dt = parseServerTime(rawDate);
      final DateTime now = DateTime.now();
      final DateTime today = DateTime(now.year, now.month, now.day);
      final DateTime txDay = DateTime(dt.year, dt.month, dt.day);

      final String dayName = _daysArabic[dt.weekday - 1];
      final String monthName = _monthsArabic[dt.month - 1];

      if (txDay == today) {
        return 'اليوم - $dayName ${dt.day} $monthName';
      } else if (txDay == today.subtract(const Duration(days: 1))) {
        return 'أمس - $dayName ${dt.day} $monthName';
      } else {
        return '$dayName ${dt.day} $monthName ${dt.year}';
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
  }) async {
    currentPage = 1;
    final bool isInitialLoad = state.data == null;

    final String? targetType = type ?? state.type;
    final String? targetContactId = contactId ?? state.contactId;
    final String? targetDateFrom = dateFrom ?? state.dateFrom;
    final String? targetDateTo = dateTo ?? state.dateTo;

    if (isInitialLoad) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: "جاري جلب قائمة المعاملات...",
          ),
          type: targetType,
          contactId: targetContactId,
          dateFrom: targetDateFrom,
          dateTo: targetDateTo,
          hasMore: true,
        ),
      );
    } else {
      emit(
        state.copyWith(
          type: targetType,
          contactId: targetContactId,
          dateFrom: targetDateFrom,
          dateTo: targetDateTo,
          hasMore: true,
        ),
      );
    }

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

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: "تعذر تحميل قائمة المعاملات",
            ),
          ),
        );
      },
      (GetListTransactionsPage page) {
        if (isClosed) return;
        currentPage = page.page;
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
          ),
        );
      },
    );
  }

  void searchTransactions(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      if (!isClosed) {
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
      }
    });
  }

  void selectFilter(int index, String? type) {
    emit(state.copyWith(selectedFilterIndex: index, type: type));
    getListTransactions(type: type);
  }

  void changeFilterType(String? type) {
    emit(state.copyWith(type: type));
    getListTransactions(type: type);
  }

  Future<void> loadMoreTransactions() async {
    if (state.isLoadingMore || !state.hasMore) return;

    emit(state.copyWith(isLoadingMore: true));
    final int nextPage = currentPage + 1;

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

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(state.copyWith(isLoadingMore: false));
      },
      (GetListTransactionsPage page) {
        if (isClosed) return;
        currentPage = nextPage;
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
