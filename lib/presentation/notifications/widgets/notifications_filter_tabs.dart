import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/notifications/widgets/notifications_filter_pill.dart';

class NotificationsFilterTabs extends StatelessWidget {
  final bool unreadOnly;
  final ValueChanged<bool> onFilterChanged;

  const NotificationsFilterTabs({
    super.key,
    required this.unreadOnly,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        NotificationsFilterPill(
          label: AppStrings.notificationsFilterAll,
          isSelected: !unreadOnly,
          onTap: () => onFilterChanged(false),
        ),
        SizedBox(width: AppSize.s8.w),
        NotificationsFilterPill(
          label: AppStrings.notificationsFilterUnread,
          isSelected: unreadOnly,
          onTap: () => onFilterChanged(true),
        ),
      ],
    );
  }
}
