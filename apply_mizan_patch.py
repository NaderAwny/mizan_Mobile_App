#!/usr/bin/env python3
"""
Mizan patch applier.

Run from the Flutter project root (the folder that contains pubspec.yaml):

    python apply_mizan_patch.py              # apply + build_runner + flutter analyze
    python apply_mizan_patch.py --dry-run    # show what would change, write nothing
    python apply_mizan_patch.py --no-build   # apply only, skip build_runner/analyze
    python apply_mizan_patch.py --revert     # restore the files from the last backup

Safety:
  * All-or-nothing: if ANY edit cannot be matched, NOTHING is written.
  * Every touched file is backed up to .mizan_patch_backup/<timestamp>/ first.
  * Idempotent: running it twice does not double-apply.
  * CRLF / LF line endings are preserved.
"""
import argparse
import json
import re
import shutil
import subprocess
import sys
import time
from pathlib import Path

try:
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")
    sys.stderr.reconfigure(encoding="utf-8", errors="replace")
except Exception:
    pass

BACKUP_ROOT = ".mizan_patch_backup"

# ─────────────────────────────────────────────────────────────────────────────
# PAYLOADS
# ─────────────────────────────────────────────────────────────────────────────
DRM_AFTER = r"""  Stream<void> get onTransactionsChanged => _transactionsController.stream;

  /// نفس الـ stream بس مع debounce (300ms). كل listener ياخد نسخته.
  Stream<void> get onTransactionsChangedDebounced {
    const Duration delay = Duration(milliseconds: 300);
    Timer? timer;
    StreamSubscription<void>? sub;
    late final StreamController<void> controller;
    controller = StreamController<void>(
      onListen: () {
        sub = _transactionsController.stream.listen((_) {
          timer?.cancel();
          timer = Timer(delay, () {
            if (!controller.isClosed) controller.add(null);
          });
        });
      },
      onCancel: () {
        timer?.cancel();
        return sub?.cancel();
      },
    );
    return controller.stream;
  }"""

STRINGS_BLOCK = r"""  // ── Home ────────────────────────────────────────────────────────────────
  static const String homeWelcomeUser = 'مرحباً بك';
  static const String homeDefaultShop = 'محل ميزان التجاري';
  static const String currencyEgp = 'ج.م';

  // ── Statistics ──────────────────────────────────────────────────────────
  static const String statsLoadingSummary = 'جاري جلب الإحصائيات العامة...';
  static const String statsLoadingMonth = 'جاري جلب إحصائيات الشهر...';
  static String statsLoadingDay(String date) =>
      'جاري جلب إحصائيات يوم $date...';
  static const String statsErrorSummary = 'تعذر تحميل الإحصائيات';
  static const String statsErrorMonth = 'تعذر تحميل إحصائيات الشهر';
  static const String statsErrorDay = 'تعذر تحميل إحصائيات اليوم';

  // ── Profile ─────────────────────────────────────────────────────────────
  static const String profileLoading = 'جاري تحميل معلومات الملف الشخصي...';
  static const String profileLoadError = 'خطأ في جلب بيانات الملف الشخصي';

  // ── Transactions list ───────────────────────────────────────────────────
  static const String txListLoading = 'جاري جلب قائمة المعاملات...';
  static const String txListLoadError = 'تعذر تحميل قائمة المعاملات';
  static const String txGroupPrevious = 'معاملات سابقة';
  static const List<String> daysArabic = <String>[
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];
  static const List<String> monthsArabic = <String>[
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
  static String txGroupToday(String day, int d, String month) =>
      'اليوم - $day $d $month';
  static String txGroupYesterday(String day, int d, String month) =>
      'أمس - $day $d $month';
  static String txGroupDate(String day, int d, String month, int year) =>
      '$day $d $month $year';"""

STATISTICS_CUBIT = r"""import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/data_refresh_manager.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/statistics_model/statistics_model.dart';
import 'package:mizan/domain/use_case/get_statistics_use_case.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/statistics/cubit/statistics_state.dart';

@injectable
class StatisticsCubit extends Cubit<StatisticsState> {
  final StatisticsUseCase _statisticsUseCase;
  final DailyStatisticsUseCase _dailyStatisticsUseCase;
  final MonthlyStatisticsUseCase _monthlyStatisticsUseCase;
  final DataRefreshManager _dataRefreshManager;
  StreamSubscription<void>? _refreshSubscription;
  int _requestId = 0; // حماية من الـ stale responses

  StatisticsCubit(
    this._statisticsUseCase,
    this._dailyStatisticsUseCase,
    this._monthlyStatisticsUseCase,
    this._dataRefreshManager,
  ) : super(const StatisticsState()) {
    _refreshSubscription = _dataRefreshManager.onTransactionsChangedDebounced
        .listen((_) => refreshSilently());
  }

  /// 'summary' | 'daily' | 'monthly' — محسوب من الـ State، مش field.
  String get selectedMode => state.selectedDate != null
      ? 'daily'
      : (state.isMonthlyMode ? 'monthly' : 'summary');

  // ── helper واحد لكل التحميلات ───────────────────────────────────────────
  Future<void> _load({
    required Future<Either<Failure, StatisticsPageModel>> Function() request,
    required StatisticsState loadingState,
    required String errorTitle,
    required bool silent,
  }) async {
    if (isClosed) return;
    final int requestId = ++_requestId;

    if (!silent || state.data == null) emit(loadingState);

    final Either<Failure, StatisticsPageModel> result = await request();
    if (isClosed || requestId != _requestId) return; // stale → تجاهل

    result.fold(
      (Failure failure) {
        if (silent && state.data != null) {
          if (state.flowState is LoadingState) {
            emit(state.copyWith(flowState: const ContentState()));
          }
          return;
        }
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: errorTitle,
            ),
          ),
        );
      },
      (StatisticsPageModel data) {
        emit(state.copyWith(flowState: const ContentState(), data: data));
      },
    );
  }

  Future<void> getSummaryStatistics({bool silent = false}) {
    return _load(
      request: () => _statisticsUseCase.execute(null),
      loadingState: state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.statsLoadingSummary,
        ),
        selectedDate: null,
        selectedMonthYear: null,
        isMonthlyMode: false,
      ),
      errorTitle: AppStrings.statsErrorSummary,
      silent: silent,
    );
  }

  /// date format: YYYY-MM-DD
  Future<void> getDailyStatistics(
    String date, {
    int? tabIndex,
    bool silent = false,
  }) {
    return _load(
      request: () => _dailyStatisticsUseCase.execute(date),
      loadingState: state.copyWith(
        flowState: LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.statsLoadingDay(date),
        ),
        selectedDate: date,
        selectedMonthYear: null,
        isMonthlyMode: false,
        selectedTabIndex: tabIndex ?? state.selectedTabIndex,
      ),
      errorTitle: AppStrings.statsErrorDay,
      silent: silent,
    );
  }

  Future<void> getMonthlyStatistics(
    String year,
    String month, {
    int? tabIndex,
    bool silent = false,
  }) {
    final String monthStr = month.padLeft(2, '0');
    return _load(
      request: () => _monthlyStatisticsUseCase.execute(
        MonthlyStatisticsInput(year: year, month: monthStr),
      ),
      loadingState: state.copyWith(
        flowState: const LoadingState(
          stateRendererType: StateRendererType.fullScreenLoadingState,
          title: AppStrings.loading,
          message: AppStrings.statsLoadingMonth,
        ),
        isMonthlyMode: true,
        selectedMonthYear: '$year-$monthStr',
        selectedDate: null,
        selectedTabIndex: tabIndex ?? state.selectedTabIndex,
      ),
      errorTitle: AppStrings.statsErrorMonth,
      silent: silent,
    );
  }

  void selectTab(int index) {
    if (isClosed) return;
    emit(state.copyWith(selectedTabIndex: index));
  }

  void changeMonthMode(bool isMonthly) {
    if (isMonthly) {
      final DateTime now = DateTime.now();
      getMonthlyStatistics(now.year.toString(), now.month.toString());
    } else {
      getSummaryStatistics();
    }
  }

  void changeSelectedDate(String date) => getDailyStatistics(date);

  // ── reload بدون تكرار ───────────────────────────────────────────────────
  void _reload({required bool silent}) {
    if (isClosed) return;
    final String? date = state.selectedDate;
    if (date != null) {
      getDailyStatistics(date, silent: silent);
      return;
    }
    final String? monthYear = state.selectedMonthYear;
    if (state.isMonthlyMode && monthYear != null) {
      final List<String> parts = monthYear.split('-');
      if (parts.length == 2) {
        getMonthlyStatistics(parts[0], parts[1], silent: silent);
        return;
      }
    }
    getSummaryStatistics(silent: silent);
  }

  void refreshSilently() => _reload(silent: true);

  void retry() => _reload(silent: false);

  @override
  Future<void> close() {
    _refreshSubscription?.cancel();
    return super.close();
  }
}"""

PROFILE_CUBIT = r"""import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/get_profile_model/get_profile_model.dart';
import 'package:mizan/domain/use_case/get_profile_use_case.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer.dart';
import 'package:mizan/presentation/common/state_randrer/state_randrer_impl.dart';
import 'package:mizan/presentation/get_profile/cubit/get_profile_state.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class GetProfileCubit extends Cubit<GetProfileState> {
  final GetProfileUsecase _getProfileUsecase;
  Future<void>? _inFlight; // أي استدعاء أثناء التحميل يستنى نفس الـ Future

  GetProfileCubit(this._getProfileUsecase) : super(const GetProfileState());

  Future<void> getProfile({bool silent = false}) {
    if (isClosed) return Future<void>.value();
    return _inFlight ??= _fetch(silent: silent).whenComplete(
      () => _inFlight = null,
    );
  }

  Future<void> _fetch({required bool silent}) async {
    if (!silent || state.data == null) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.profileLoading,
          ),
        ),
      );
    }

    final Either<Failure, GetProfileModel> result = await _getProfileUsecase
        .execute(null);
    if (isClosed) return;

    result.fold(
      (Failure failure) {
        if (silent && state.data != null) {
          if (state.flowState is LoadingState) {
            emit(state.copyWith(flowState: const ContentState()));
          }
          return;
        }
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.profileLoadError,
            ),
          ),
        );
      },
      (GetProfileModel profile) {
        emit(state.copyWith(data: profile, flowState: const ContentState()));
      },
    );
  }
}"""

TRANSACTION_CUBIT = r"""import 'dart:async';

import 'package:dartz/dartz.dart';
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
}"""


def D(s):
    """Trim only the leading/trailing newlines, keep indentation."""
    return s.strip("\n")


# ─────────────────────────────────────────────────────────────────────────────
# EDIT DEFINITIONS
#   before : exact text to find (must occur exactly once)
#   regex  : alternative to `before`
#   after  : replacement
#   marker : if this text is already in the file, the edit counts as applied
# ─────────────────────────────────────────────────────────────────────────────
DRM_EDITS = [
    dict(
        before=D("  Stream<void> get onTransactionsChanged => _transactionsController.stream;"),
        after=DRM_AFTER.strip("\n"),
        marker="onTransactionsChangedDebounced",
    ),
]

STATE_EDITS = [
    dict(
        before=D("    @Default(false) bool isLoadingMore,"),
        after=D("    @Default(1) int currentPage,\n    @Default(false) bool isLoadingMore,"),
        marker="int currentPage",
    ),
]

NOTIF_EDITS = [
    dict(
        before=D("  int currentPage = 1;\n  final int pageSize = 20;"),
        after=D(
            "  int get currentPage => state.currentPage;\n"
            "  final int pageSize = 20;\n"
            "  int _listRequestId = 0; // stale-response protection (getNotifications vs loadMore)"
        ),
        marker="_listRequestId = 0",
    ),
    dict(
        before=D(
            "  Future<void> fetchUnreadCount() async {\n"
            "    final Either<Failure, NotificationsPage> result ="
        ),
        after=D(
            "  Future<void> fetchUnreadCount() async {\n"
            "    if (isClosed) return;\n"
            "    final Either<Failure, NotificationsPage> result ="
        ),
        marker="fetchUnreadCount() async {\n    if (isClosed) return;",
    ),
    dict(
        before=D(
            "    currentPage = 1;\n"
            "    final bool isInitialLoad = state.data == null;\n"
            "    final bool targetUnreadOnly = unreadOnly ?? state.unreadOnly;"
        ),
        after=D(
            "    if (isClosed) return;\n"
            "    final int requestId = ++_listRequestId;\n"
            "    final bool isInitialLoad = state.data == null;\n"
            "    final bool targetUnreadOnly = unreadOnly ?? state.unreadOnly;"
        ),
        marker="final int requestId = ++_listRequestId;",
    ),
    dict(
        before=D(
            "          unreadOnly: targetUnreadOnly,\n"
            "          hasMore: true,\n"
            "        ),\n"
            "      );\n"
            "    } else {\n"
            "      emit(state.copyWith(unreadOnly: targetUnreadOnly, hasMore: true));\n"
            "    }"
        ),
        after=D(
            "          unreadOnly: targetUnreadOnly,\n"
            "          hasMore: true,\n"
            "          isLoadingMore: false,\n"
            "        ),\n"
            "      );\n"
            "    } else {\n"
            "      emit(\n"
            "        state.copyWith(\n"
            "          unreadOnly: targetUnreadOnly,\n"
            "          hasMore: true,\n"
            "          isLoadingMore: false,\n"
            "        ),\n"
            "      );\n"
            "    }"
        ),
        marker="unreadOnly: targetUnreadOnly,\n          hasMore: true,\n          isLoadingMore: false,",
    ),
    dict(
        before=D(
            "            unreadOnly: targetUnreadOnly,\n"
            "          ),\n"
            "        );\n"
            "\n"
            "    result.fold("
        ),
        after=D(
            "            unreadOnly: targetUnreadOnly,\n"
            "          ),\n"
            "        );\n"
            "    if (isClosed || requestId != _listRequestId) return; // stale\n"
            "\n"
            "    result.fold("
        ),
        marker="requestId != _listRequestId) return; // stale",
    ),
    dict(
        before=D(
            "        currentPage = page.page;\n"
            "        final int calculatedUnread = targetUnreadOnly\n"
            "            ? page.totalCount\n"
            "            : page.items.where((NotificationModel n) => !n.isRead).length;\n"
            "\n"
            "        final int newUnread = targetUnreadOnly\n"
            "            ? page.totalCount\n"
            "            : calculatedUnread;"
        ),
        after=D(
            "        final int newUnread = targetUnreadOnly\n"
            "            ? page.totalCount\n"
            "            : page.items.where((NotificationModel n) => !n.isRead).length;"
        ),
        marker="final int newUnread = targetUnreadOnly\n            ? page.totalCount\n            : page.items",
    ),
    dict(
        before=D(
            "    if (state.isLoadingMore || !state.hasMore) return;\n"
            "\n"
            "    emit(state.copyWith(isLoadingMore: true));\n"
            "    final int nextPage = currentPage + 1;"
        ),
        after=D(
            "    if (isClosed || state.isLoadingMore || !state.hasMore) return;\n"
            "\n"
            "    final int requestId = _listRequestId;\n"
            "    emit(state.copyWith(isLoadingMore: true));\n"
            "    final int nextPage = state.currentPage + 1;"
        ),
        marker="final int requestId = _listRequestId;",
    ),
    dict(
        before=D(
            "            unreadOnly: state.unreadOnly,\n"
            "          ),\n"
            "        );\n"
            "\n"
            "    result.fold("
        ),
        after=D(
            "            unreadOnly: state.unreadOnly,\n"
            "          ),\n"
            "        );\n"
            "    if (isClosed || requestId != _listRequestId) return;\n"
            "\n"
            "    result.fold("
        ),
        marker="requestId != _listRequestId) return;\n\n    result.fold(",
    ),
    dict(
        before="        currentPage = nextPage;\n",
        after="",
        marker=None,
    ),
    dict(
        before=D(
            "    final List<NotificationModel>? originalList = currentList\n"
            "        ?.map((NotificationModel n) => n)\n"
            "        .toList();"
        ),
        after=D(
            "    final List<NotificationModel>? originalList = currentList == null\n"
            "        ? null\n"
            "        : List<NotificationModel>.from(currentList);"
        ),
        marker="originalList = currentList == null",
    ),
]

HOME_EDITS = [
    dict(
        before="  late final NotificationsCubit _notificationsCubit;\n",
        after="  late final NotificationsCubit _notificationsCubit;\n  late final GetProfileCubit _profileCubit;\n",
        marker="late final GetProfileCubit _profileCubit;",
    ),
    dict(
        before=D(
            "    final GetProfileCubit profile = getIt<GetProfileCubit>();\n"
            "    if (profile.state.data == null) profile.getProfile();"
        ),
        after=D(
            "    _profileCubit = getIt<GetProfileCubit>();\n"
            "    if (_profileCubit.state.data == null) _profileCubit.getProfile();"
        ),
        marker="_profileCubit = getIt<GetProfileCubit>();",
    ),
    dict(
        before="BlocProvider<GetProfileCubit>.value(value: getIt<GetProfileCubit>()),",
        after="BlocProvider<GetProfileCubit>.value(value: _profileCubit),",
        marker="BlocProvider<GetProfileCubit>.value(value: _profileCubit)",
    ),
    dict(
        before=D(
            "            context.read<GetProfileCubit>().getProfile(),\n"
            "            context.read<StatisticsCubit>().getMonthlyStatistics(\n"
            "              now.year.toString(),\n"
            "              now.month.toString(),\n"
            "            ),\n"
            "            context.read<GetListTransactionCubit>().getListTransactions(),"
        ),
        after=D(
            "            context.read<GetProfileCubit>().getProfile(silent: true),\n"
            "            context.read<StatisticsCubit>().getMonthlyStatistics(\n"
            "              now.year.toString(),\n"
            "              now.month.toString(),\n"
            "              silent: true,\n"
            "            ),\n"
            "            context.read<GetListTransactionCubit>().getListTransactions(\n"
            "              silent: true,\n"
            "            ),"
        ),
        marker="getProfile(silent: true)",
    ),
    dict(
        regex=r'"مرحب[^"\n]*"',
        after="AppStrings.homeWelcomeUser",
        marker="AppStrings.homeWelcomeUser",
    ),
    dict(
        regex=r'"محل ميزان[^"\n]*"',
        after="AppStrings.homeDefaultShop",
        marker="AppStrings.homeDefaultShop",
    ),
    dict(
        regex=r'currency:\s*"ج\.م"',
        after="currency: AppStrings.currencyEgp",
        marker="AppStrings.currencyEgp",
    ),
]

LAZY_TO_INJECTABLE = [
    "GetListTransactionsUseCase",
    "GetNotificationsUseCase",
    "GetInstallmentsHistoryUseCase",
    "GetListVoiceNotesUseCase",
    "GetVoiceNotesSummaryUseCase",
]

DUP_CLASSES = [
    "StatisticsUseCase",
    "DailyStatisticsUseCase",
    "MonthlyStatisticsUseCase",
    "MonthlyStatisticsInput",
]


# ─────────────────────────────────────────────────────────────────────────────
# Engine
# ─────────────────────────────────────────────────────────────────────────────
class Patcher:
    def __init__(self, root: Path):
        self.root = root
        self.staged = {}    # Path -> new normalized text
        self.orig = {}      # Path -> (normalized text, eol)
        self.report = []    # (status, label, detail)
        self.errors = []
        self.warnings = []

    # file helpers
    def load(self, path: Path):
        if path not in self.orig:
            raw = path.read_bytes().decode("utf-8")
            eol = "\r\n" if "\r\n" in raw else "\n"
            self.orig[path] = (raw.replace("\r\n", "\n"), eol)
        return self.staged.get(path, self.orig[path][0])

    def find(self, name, must_contain=None, override=None):
        if override:
            p = (self.root / override).resolve()
            if not p.is_file():
                self.errors.append(f"{override}: file given on the command line does not exist")
                return None
            return p
        hits = [p for p in (self.root / "lib").rglob(name) if p.is_file()]
        if must_contain:
            hits = [p for p in hits if must_contain in self.load(p)]
        if not hits and must_contain:
            # fallback: the file name is different on this project -> search by content
            for p in (self.root / "lib").rglob("*.dart"):
                if p.name.endswith((".g.dart", ".freezed.dart", ".config.dart")):
                    continue
                try:
                    if must_contain in self.load(p):
                        hits.append(p)
                except Exception:
                    pass
            if hits:
                self.warnings.append(f"{name} not found by name; matched by content '{must_contain}' -> " +
                                     ", ".join(self.rel(h) for h in hits))
        if not hits:
            self.errors.append(f"{name}: file not found under lib/" + (f" (containing '{must_contain}')" if must_contain else "")
                               + "\n      -> pass it explicitly: --home-file lib/path/to/file.dart")
            return None
        if len(hits) > 1:
            self.errors.append(f"{name}: found {len(hits)} candidates, ambiguous: " + ", ".join(self.rel(h) for h in hits)
                               + "\n      -> pass it explicitly: --home-file lib/path/to/file.dart")
            return None
        return hits[0]

    def rel(self, p):
        return str(p.relative_to(self.root)).replace("\\", "/")

    # operations
    def replace_whole(self, label, path, new_text, must_contain):
        if path is None:
            return
        cur = self.load(path)
        if must_contain not in cur:
            self.errors.append(f"[{label}] {self.rel(path)} does not contain '{must_contain}' - refusing to overwrite")
            return
        new_text = new_text.strip("\n") + "\n"
        if cur == new_text:
            self.report.append(("skip", label, "already applied"))
            return
        self.staged[path] = new_text
        self.report.append(("ok", label, f"{self.rel(path)} replaced"))

    def apply_edits(self, label, path, edits):
        if path is None:
            return
        text = self.load(path)
        applied, skipped = 0, 0
        for i, e in enumerate(edits, 1):
            marker = e.get("marker")
            if marker and marker in text:
                skipped += 1
                continue
            if "regex" in e:
                matches = list(re.finditer(e["regex"], text))
                if len(matches) == 0:
                    self.errors.append(f"[{label}] edit #{i}: regex not found in {self.rel(path)}: {e['regex']}")
                    continue
                if len(matches) > 1:
                    self.errors.append(f"[{label}] edit #{i}: regex matched {len(matches)} times in {self.rel(path)}: {e['regex']}")
                    continue
                m = matches[0]
                text = text[: m.start()] + e["after"] + text[m.end():]
                applied += 1
                continue
            before = e["before"]
            n = text.count(before)
            if n == 0:
                if marker is None and e["after"] == "":
                    skipped += 1  # removal already done
                    continue
                self.errors.append(f"[{label}] edit #{i}: 'before' text not found in {self.rel(path)}:\n---\n{before}\n---")
                continue
            if n > 1:
                self.errors.append(f"[{label}] edit #{i}: 'before' text matched {n} times in {self.rel(path)} (ambiguous):\n---\n{before}\n---")
                continue
            text = text.replace(before, e["after"], 1)
            applied += 1
        if applied:
            self.staged[path] = text
            self.report.append(("ok", label, f"{self.rel(path)}: {applied} edit(s) applied, {skipped} already present"))
        else:
            self.report.append(("skip", label, f"{self.rel(path)}: nothing to do ({skipped} already present)"))

    # ── tasks ────────────────────────────────────────────────────────────────
    def task_drm(self):
        p = self.find("data_refresh_manager.dart", "class DataRefreshManager")
        self.apply_edits("1 DataRefreshManager debounce", p, DRM_EDITS)

    def task_strings(self):
        p = self.find("strings_manager.dart", "class AppStrings")
        if p is None:
            return
        text = self.load(p)
        decls = re.findall(r"static\s+(?:const\s+)?[^;]+?;", STRINGS_BLOCK, flags=re.S)
        to_add, existing = [], []
        for d in decls:
            m = re.search(r"static\s+(?:const\s+)?[\w<>, ?]+?\s+(\w+)\s*(?:=|\()", d)
            if not m:
                self.errors.append(f"[2 AppStrings] could not parse declaration: {d[:60]}")
                continue
            name = m.group(1)
            if re.search(r"\b" + re.escape(name) + r"\s*(=|\()", text):
                existing.append(name)
            else:
                to_add.append(d.strip())
        if existing:
            self.warnings.append("AppStrings: already defined, skipped -> " + ", ".join(existing))
        if not to_add:
            self.report.append(("skip", "2 AppStrings", "nothing to add"))
            return
        m = re.search(r"class\s+AppStrings\s*\{", text)
        if not m:
            self.errors.append("[2 AppStrings] 'class AppStrings {' not found")
            return
        block = "\n  // ── Added by mizan patch ───────────────────────────────\n" + \
                "".join("  " + d.replace("\n", "\n  ").rstrip() + "\n" for d in to_add)
        text = text[: m.end()] + block + text[m.end():]
        self.staged[p] = text
        self.report.append(("ok", "2 AppStrings", f"{self.rel(p)}: {len(to_add)} declaration(s) added"))

    def task_statistics(self):
        p = self.find("statistics_cubit.dart", "class StatisticsCubit")
        self.replace_whole("3 StatisticsCubit", p, STATISTICS_CUBIT, "class StatisticsCubit")

    def task_profile(self):
        p = self.find("get_profile_cubit.dart", "class GetProfileCubit")
        self.replace_whole("4 GetProfileCubit", p, PROFILE_CUBIT, "class GetProfileCubit")

    def task_tx_state(self):
        p = self.find("get_list_transaction_state.dart", "class GetListTransactionState")
        self.apply_edits("5 GetListTransactionState", p, STATE_EDITS)

    def task_tx_cubit(self):
        p = self.find("get_list_transaction_cubit.dart", "class GetListTransactionCubit")
        self.replace_whole("6 GetListTransactionCubit", p, TRANSACTION_CUBIT, "class GetListTransactionCubit")

    def task_notifications(self):
        p = self.find("notifications_cubit.dart", "class NotificationsCubit")
        self.apply_edits("7 NotificationsCubit", p, NOTIF_EDITS)

    def task_home(self):
        p = self.find("home_view.dart", "class _HomeDashboardTab", override=getattr(self, "home_override", None))
        self.apply_edits("8 HomeView", p, HOME_EDITS)

    def task_di(self):
        lib = self.root / "lib"
        dart_files = [f for f in lib.rglob("*.dart")
                      if not f.name.endswith((".g.dart", ".freezed.dart", ".config.dart"))]
        # lazySingleton -> injectable
        for cls in LAZY_TO_INJECTABLE:
            found = False
            for f in dart_files:
                t = self.load(f)
                if re.search(r"\bclass\s+" + cls + r"\b", t):
                    found = True
                    pat = re.compile(r"@(?:lazySingleton|LazySingleton\(\s*\))\s*\n(\s*)class\s+" + cls + r"\b")
                    if pat.search(t):
                        new = pat.sub(lambda m: "@injectable\n" + m.group(1) + "class " + cls, t, count=1)
                        self.staged[f] = new
                        self.report.append(("ok", "9 DI", f"{self.rel(f)}: {cls} @lazySingleton -> @injectable"))
                    elif re.search(r"@injectable\s*\n\s*class\s+" + cls + r"\b", t):
                        self.report.append(("skip", "9 DI", f"{cls}: already @injectable"))
                    else:
                        self.warnings.append(f"DI: {cls} in {self.rel(f)} has a non-standard annotation - change it to @injectable manually")
                    break
            if not found:
                self.warnings.append(f"DI: class {cls} not found in lib/")
        # duplicates (report only)
        for cls in DUP_CLASSES:
            where = [self.rel(f) for f in dart_files if re.search(r"\bclass\s+" + cls + r"\b", self.load(f))]
            if len(where) > 1:
                self.warnings.append(
                    f"DUPLICATE class {cls} defined in: " + ", ".join(where) +
                    "\n      -> keep the one in get_statistics_use_case.dart, delete the others, and fix imports (manual step)."
                )


def run(cmd, cwd):
    print(f"\n$ {cmd}")
    return subprocess.run(cmd, cwd=str(cwd), shell=True).returncode


def revert(root: Path):
    base = root / BACKUP_ROOT
    if not base.exists():
        print("No backups found.")
        return 1
    last = sorted(d for d in base.iterdir() if d.is_dir())[-1]
    manifest = json.loads((last / "manifest.json").read_text(encoding="utf-8"))
    for rel in manifest:
        src = last / "files" / rel
        dst = root / rel
        if src.exists():
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(src, dst)
            print(f"restored {rel}")
    print(f"\nReverted from {last.name}. Run build_runner again to regenerate *.freezed.dart / di.config.dart.")
    return 0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--no-build", action="store_true")
    ap.add_argument("--revert", action="store_true")
    ap.add_argument("--root", default=".")
    ap.add_argument("--home-file", default=None, help="path of the file containing HomeView, e.g. lib/presentation/home/home_screen.dart")
    a = ap.parse_args()

    root = Path(a.root).resolve()
    if not (root / "pubspec.yaml").exists() or not (root / "lib").is_dir():
        print(f"ERROR: run this from the Flutter project root (pubspec.yaml + lib/). Current: {root}")
        return 2

    if a.revert:
        return revert(root)

    pt = Patcher(root)
    pt.home_override = a.home_file
    for task in (pt.task_drm, pt.task_strings, pt.task_statistics, pt.task_profile,
                 pt.task_tx_state, pt.task_tx_cubit, pt.task_notifications,
                 pt.task_home, pt.task_di):
        task()

    print("\n=== Plan ===")
    for status, label, detail in pt.report:
        print(f"  [{status.upper():4}] {label}: {detail}")
    for w in pt.warnings:
        print(f"  [WARN] {w}")

    if pt.errors:
        print("\n=== ERRORS - nothing was written ===")
        for e in pt.errors:
            print(f"  [FAIL] {e}\n")
        print("Send these errors to Claude together with the failing file.")
        return 1

    if a.dry_run:
        print("\nDry run: no files written.")
        return 0

    if not pt.staged:
        print("\nNothing to change (already applied).")
    else:
        stamp = time.strftime("%Y%m%d_%H%M%S")
        bdir = root / BACKUP_ROOT / stamp
        manifest = []
        for path in pt.staged:
            rel = path.relative_to(root)
            dst = bdir / "files" / rel
            dst.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(path, dst)
            manifest.append(str(rel).replace("\\", "/"))
        (bdir / "manifest.json").write_text(json.dumps(manifest), encoding="utf-8")
        for path, text in pt.staged.items():
            eol = pt.orig[path][1] if path in pt.orig else "\n"
            path.write_bytes(text.replace("\n", eol).encode("utf-8"))
        print(f"\nWrote {len(pt.staged)} file(s). Backup: {BACKUP_ROOT}/{stamp}  (undo: python {Path(sys.argv[0]).name} --revert)")

    if a.no_build:
        print("\nSkipped build (--no-build). Now run:\n  dart run build_runner build --delete-conflicting-outputs\n  flutter analyze")
        return 0

    rc = run("dart run build_runner build --delete-conflicting-outputs", root)
    if rc != 0:
        print("\nbuild_runner FAILED - see output above.")
        return rc
    rc = run("flutter analyze", root)
    print("\nDONE" if rc == 0 else "\nflutter analyze reported issues - see output above.")
    return rc


if __name__ == "__main__":
    sys.exit(main())
