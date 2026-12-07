import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/notification_model/notification_model.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_state.dart';
import 'package:mizan/presentation/notifications/widgets/notification_card.dart';
import 'package:mizan/presentation/notifications/widgets/notification_date_header.dart';
import 'package:mizan/presentation/notifications/widgets/notifications_load_more.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class NotificationsListBody extends StatelessWidget {
  final NotificationsState state;

  const NotificationsListBody({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final List<Object> rows = state.groupedRows;

    return RefreshIndicator(
      onRefresh: () => context.read<NotificationsCubit>().getNotifications(),
      color: ColorManager.primary,
      backgroundColor: ColorManager.surface,
      child: ListView.builder(
        scrollCacheExtent: const ScrollCacheExtent.pixels(600),
        padding: EdgeInsets.symmetric(horizontal: AppPadding.p16.w, vertical: AppPadding.p8.h),
        itemCount: rows.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == rows.length) {
            return NotificationsLoadMore(
              key: const ValueKey<String>('notifications_load_more'),
              isLoadingMore: state.isLoadingMore,
              hasMore: state.hasMore,
              currentPage: state.currentPage,
              totalPages: state.totalPages,
              onLoadMore: () =>
                  context.read<NotificationsCubit>().loadMoreNotifications(),
            );
          }

          final Object entry = rows[index];
          if (entry is String) {
            return NotificationDateHeader(
              key: ValueKey<String>('header_$entry'),
              title: entry,
            );
          }

          final NotificationModel item = entry as NotificationModel;
          return NotificationCard(
            key: ValueKey<String>(item.id),
            item: item,
          );
        },
      ),
    );
  }
}
