import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/services/app_badge_service.dart';
import 'package:mizan/data/network/failure.dart';
import 'package:mizan/domain/model/notification_model/notification_model.dart';
import 'package:mizan/domain/use_case/notification/get_notifications_use_case.dart';
import 'package:mizan/domain/use_case/notification/mark_all_notifications_read_use_case.dart';
import 'package:mizan/domain/use_case/notification/mark_notification_read_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_state.dart';
import 'package:mizan/presentation/notifications/widgets/notification_formatters.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

@lazySingleton
class NotificationsCubit extends Cubit<NotificationsState> {
  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationReadUseCase _markNotificationReadUseCase;
  final MarkAllNotificationsReadUseCase _markAllNotificationsReadUseCase;

  NotificationsCubit(
    this._getNotificationsUseCase,
    this._markNotificationReadUseCase,
    this._markAllNotificationsReadUseCase,
  ) : super(const NotificationsState());

  int get currentPage => state.currentPage;
  final int pageSize = 20;
  int _listRequestId =
      0; // stale-response protection (getNotifications vs loadMore)

  // ── Badge helper ─────────────────────────────────────────────────────────
  void _syncBadge(int count) => AppBadgeService.updateCount(count);

  void reset() {
    _listRequestId++;
    if (!isClosed) {
      emit(const NotificationsState());
    }
    _syncBadge(0);
  }

  List<Object> _buildGroupedRows(List<NotificationModel> items) {
    final Map<String, List<NotificationModel>> grouped =
        <String, List<NotificationModel>>{};
    for (final NotificationModel item in items) {
      final String label = NotificationFormatters.getGroupLabel(item.createdAt);
      grouped.putIfAbsent(label, () => <NotificationModel>[]).add(item);
    }

    final List<Object> rows = <Object>[];
    for (final MapEntry<String, List<NotificationModel>> entry
        in grouped.entries) {
      rows.add(entry.key);
      rows.addAll(entry.value);
    }
    return rows;
  }

  /// جلب عدد الإشعارات غير المقروءة لتحديث الـ Badge
  Future<void> fetchUnreadCount() async {
    if (isClosed) return;
    final Either<Failure, NotificationsPage> result =
        await _getNotificationsUseCase.execute(
          GetNotificationsParams(page: 1, pageSize: 1, unreadOnly: true),
        );
    result.fold((_) {}, (NotificationsPage page) {
      if (!isClosed) {
        emit(state.copyWith(unreadCount: page.totalCount));
        _syncBadge(page.totalCount);
      }
    });
  }

  // ── 7.1 first load / refresh / change filter ─────────────────────────────
  Future<void> getNotifications({bool? unreadOnly}) async {
    if (isClosed) return;
    final int requestId = ++_listRequestId;
    final bool isInitialLoad = state.data == null;
    final bool targetUnreadOnly = unreadOnly ?? state.unreadOnly;

    if (isInitialLoad) {
      emit(
        state.copyWith(
          flowState: const LoadingState(
            stateRendererType: StateRendererType.fullScreenLoadingState,
            title: AppStrings.loading,
            message: AppStrings.notificationsLoading,
          ),
          unreadOnly: targetUnreadOnly,
          hasMore: true,
          isLoadingMore: false,
        ),
      );
    } else {
      emit(
        state.copyWith(
          unreadOnly: targetUnreadOnly,
          hasMore: true,
          isLoadingMore: false,
        ),
      );
    }

    final Either<Failure, NotificationsPage> result =
        await _getNotificationsUseCase.execute(
          GetNotificationsParams(
            page: 1,
            pageSize: pageSize,
            unreadOnly: targetUnreadOnly,
          ),
        );
    if (isClosed || requestId != _listRequestId) return; // stale

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(
          state.copyWith(
            flowState: ErrorState(
              StateRendererType.fullScreenErrorState,
              failure.message,
              title: AppStrings.notificationsLoadError,
            ),
          ),
        );
      },
      (NotificationsPage page) {
        if (isClosed) return;
        final int newUnread = targetUnreadOnly
            ? page.totalCount
            : page.items.where((NotificationModel n) => !n.isRead).length;
        emit(
          state.copyWith(
            flowState: page.items.isEmpty
                ? EmptyState(
                    targetUnreadOnly
                        ? AppStrings.notificationsUnreadEmpty
                        : AppStrings.notificationsEmpty,
                  )
                : const ContentState(),
            data: page.items,
            groupedRows: _buildGroupedRows(page.items),
            hasMore: page.hasNextPage,
            totalCount: page.totalCount,
            unreadCount: newUnread,
            currentPage: page.page,
            totalPages: page.totalPages,
          ),
        );
        _syncBadge(newUnread);

        if (!targetUnreadOnly) {
          fetchUnreadCount();
        }
      },
    );
  }

  /// فلتر: الكل / غير مقروءة
  void changeUnreadFilter(bool unreadOnly) {
    if (unreadOnly == state.unreadOnly && state.data != null) return;
    getNotifications(unreadOnly: unreadOnly);
  }

  // ── load more (same shape as loadMoreInstallments) ───────────────────────
  Future<void> loadMoreNotifications() async {
    if (isClosed || state.isLoadingMore || !state.hasMore) return;

    final int requestId = _listRequestId;
    emit(state.copyWith(isLoadingMore: true));
    final int nextPage = state.currentPage + 1;

    final Either<Failure, NotificationsPage> result =
        await _getNotificationsUseCase.execute(
          GetNotificationsParams(
            page: nextPage,
            pageSize: pageSize,
            unreadOnly: state.unreadOnly,
          ),
        );
    if (isClosed || requestId != _listRequestId) return;

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        emit(state.copyWith(isLoadingMore: false));
      },
      (NotificationsPage page) {
        if (isClosed) return;
        final List<NotificationModel> currentItems =
            state.data ?? <NotificationModel>[];
        final List<NotificationModel> updatedItems = <NotificationModel>[
          ...currentItems,
          ...page.items,
        ];
        emit(
          state.copyWith(
            data: updatedItems,
            groupedRows: _buildGroupedRows(updatedItems),
            isLoadingMore: false,
            hasMore: page.hasNextPage,
            totalCount: page.totalCount,
            currentPage: page.page,
            totalPages: page.totalPages,
          ),
        );
      },
    );
  }

  // ── 7.2 mark one as read — optimistic + revert (mirror ContactsCubit.toggleVip) ──
  Future<void> markAsRead(String notificationId) async {
    final List<NotificationModel>? currentList = state.data;
    if (currentList == null || currentList.isEmpty) return;

    final int index = currentList.indexWhere(
      (NotificationModel n) => n.id == notificationId,
    );
    if (index == -1) return;

    final NotificationModel original = currentList[index];
    if (original.isRead) return; // already read → no API call

    // Optimistic update: mark as read immediately in UI
    final List<NotificationModel> optimisticList = List<NotificationModel>.from(
      currentList,
    );
    optimisticList[index] = _withReadFlag(original, true);
    final int newUnread = state.unreadCount > 0 ? state.unreadCount - 1 : 0;
    emit(
      state.copyWith(
        data: optimisticList,
        groupedRows: _buildGroupedRows(optimisticList),
        unreadCount: newUnread,
        flowState: null, // clear any stale flowState before API call
      ),
    );
    _syncBadge(newUnread);

    final Either<Failure, NotificationReadStatus> result =
        await _markNotificationReadUseCase.execute(notificationId);

    result.fold(
      (Failure failure) {
        if (isClosed) return;
        // Revert optimistic update on failure
        final List<NotificationModel> revertedList =
            List<NotificationModel>.from(state.data ?? optimisticList);
        final int revIndex = revertedList.indexWhere(
          (NotificationModel n) => n.id == notificationId,
        );
        if (revIndex != -1) revertedList[revIndex] = original;
        // رجوع هادي من غير dialog — دي عملية خلفية
        final int revertedUnread = state.unreadCount + 1;
        emit(
          state.copyWith(
            data: revertedList,
            groupedRows: _buildGroupedRows(revertedList),
            unreadCount: revertedUnread,
            flowState: null,
          ),
        );
        _syncBadge(revertedUnread);
      },
      (NotificationReadStatus status) {
        if (isClosed) return;
        // Confirm with server's actual isRead value
        final List<NotificationModel> confirmedList =
            List<NotificationModel>.from(state.data ?? optimisticList);
        final int confirmedIndex = confirmedList.indexWhere(
          (NotificationModel n) => n.id == notificationId,
        );
        if (confirmedIndex != -1) {
          confirmedList[confirmedIndex] = _withReadFlag(
            original,
            status.isRead,
          );
        }
        emit(
          state.copyWith(
            data: confirmedList,
            groupedRows: _buildGroupedRows(confirmedList),
            flowState: null,
          ),
        );
      },
    );
  }

  // ── 7.3 mark all as read — popup states (action), then refresh from server ──
  Future<void> markAllAsRead() async {
    final List<NotificationModel>? currentList = state.data;
    // Capture a deep copy of the original list so the revert is independent
    // of any future optimistic mutations applied to state.data.
    final List<NotificationModel>? originalList = currentList == null
        ? null
        : List<NotificationModel>.from(currentList);
    final int previousUnreadCount = state.unreadCount;

    // Optimistically mark all current items as read and set unreadCount to 0
    if (currentList != null && currentList.isNotEmpty) {
      final List<NotificationModel> updatedList = currentList
          .map((NotificationModel n) => _withReadFlag(n, true))
          .toList();
      emit(
        state.copyWith(
          data: updatedList,
          groupedRows: _buildGroupedRows(updatedList),
          unreadCount: 0,
          flowState: const LoadingState(
            stateRendererType: StateRendererType.popupLoadingState,
            message: AppStrings.markAllLoading,
          ),
        ),
      );
    } else {
      emit(
        state.copyWith(
          unreadCount: 0,
          flowState: const LoadingState(
            stateRendererType: StateRendererType.popupLoadingState,
            message: AppStrings.markAllLoading,
          ),
        ),
      );
    }

    final Either<Failure, void> result = await _markAllNotificationsReadUseCase
        .execute(null);

    await result.fold(
      (Failure failure) async {
        if (isClosed) return;
        // Revert optimistic changes and show error popup via FlowDialog listener.
        emit(
          state.copyWith(
            data: originalList,
            groupedRows: originalList == null
                ? state.groupedRows
                : _buildGroupedRows(originalList),
            unreadCount: previousUnreadCount,
            flowState: ErrorState(
              StateRendererType.popupErrorState,
              failure.message,
              title: AppStrings.markAllFailed,
            ),
          ),
        );
      },
      (void _) async {
        if (isClosed) return;
        _syncBadge(0);
        // Silent refresh — since data != null, getNotifications() skips the
        // full-screen loader and just sets ContentState which closes the popup.
        await getNotifications();
      },
    );
  }

  NotificationModel _withReadFlag(NotificationModel n, bool isRead) {
    return n.copyWith(isRead: isRead);
  }
}
