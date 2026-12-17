import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/domain/model/notification_model/notification_model.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/presentation/notifications/widgets/notification_formatters.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class NotificationCard extends StatelessWidget {
  final NotificationModel item;

  const NotificationCard({super.key, required this.item});

  Future<void> _onTap(BuildContext context) async {
    // Await markAsRead so any error popup shows BEFORE navigation,
    // not when the user returns from transaction details.
    if (!item.isRead) {
      await context.read<NotificationsCubit>().markAsRead(item.id);
    }

    // Navigate only if the widget is still mounted after the async gap.
    if (!context.mounted) return;

    if (item.transactionId.isNotEmpty) {
      await context.push(
        Routes.transactionDetailsRoute,
        extra: item.transactionId,
      );
      // Note: no getNotifications() on return — the optimistic update
      // in markAsRead() already reflects the read state. A full reload
      // would unnecessarily trigger ContentState → dismissDialog() and
      // could flash stale popup contexts.
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isUnread = !item.isRead;
    // تنبيهات الشذوذ من الباك إند بتيجي كإشعارات عادية بأنواع جديدة
    final String normalizedType = item.type.toLowerCase();
    final bool isAnomaly =
        normalizedType.contains('anomaly') ||
        normalizedType.contains('insight') ||
        normalizedType.contains('alert');

    return Padding(
      padding: EdgeInsets.only(bottom: AppPadding.p10.h),
      child: Material(
        color: ColorManager.transparent,
        child: InkWell(
          onTap: () => _onTap(context),
          borderRadius: BorderRadius.circular(AppRadius.r14.r),
          child: Container(
            padding: EdgeInsets.all(AppPadding.p14.r),
            decoration: BoxDecoration(
              color: isUnread
                  ? ColorManager.lightPrimary.withAlpha(45)
                  : ColorManager.surface,
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
              border: Border.all(
                color: isUnread
                    ? ColorManager.primary.withAlpha(80)
                    : ColorManager.border,
                width: AppSize.s1,
              ),
              boxShadow: isUnread
                  ? const <BoxShadow>[
                      BoxShadow(
                        color: ColorManager.c0DC57B57,
                        blurRadius: AppSize.s6,
                        offset: Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // Notification Icon
                Container(
                  width: AppSize.s38.r,
                  height: AppSize.s38.r,
                  decoration: BoxDecoration(
                    color: isAnomaly
                        ? ColorManager.warningContainer
                        : isUnread
                        ? ColorManager.lightPrimary
                        : ColorManager.surfaceVariant,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: isAnomaly
                        ? Icon(
                            Icons.trending_down_rounded,
                            color: ColorManager.warning,
                            size: AppSize.s18.r,
                          )
                        : SvgPicture.asset(
                            IconAssets.bell,
                            width: AppSize.s18.r,
                            height: AppSize.s18.r,
                            colorFilter: ColorFilter.mode(
                              isUnread
                                  ? ColorManager.primary
                                  : ColorManager.textTertiary,
                              BlendMode.srcIn,
                            ),
                          ),
                  ),
                ),
                SizedBox(width: AppSize.s12.w),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Title & Time & Unread Dot
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              item.title,
                              style: getBoldStyle(
                                color: ColorManager.textPrimary,
                                fontSize: FontSize.s14,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          SizedBox(width: AppSize.s8.w),
                          Text(
                            NotificationFormatters.formatRelativeTime(
                              item.createdAt,
                            ),
                            style: getRegularStyle(
                              color: ColorManager.textTertiary,
                              fontSize: FontSize.s11,
                            ),
                          ),
                          if (isUnread) ...<Widget>[
                            SizedBox(width: AppSize.s6.w),
                            Container(
                              width: AppSize.s8.r,
                              height: AppSize.s8.r,
                              decoration: const BoxDecoration(
                                color: ColorManager.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      if (isAnomaly) ...<Widget>[
                        SizedBox(height: AppSize.s6.h),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppPadding.p8.w,
                            vertical: AppPadding.p2.h,
                          ),
                          decoration: BoxDecoration(
                            color: ColorManager.warningContainer,
                            borderRadius: BorderRadius.circular(
                              AppRadius.r8.r,
                            ),
                            border: Border.all(
                              color: ColorManager.warningBorder,
                            ),
                          ),
                          child: Text(
                            AppStrings.anomalyNotificationLabel,
                            style: getBoldStyle(
                              color: ColorManager.warning,
                              fontSize: FontSize.s11,
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: AppSize.s6.h),
                      // Message
                      Text(
                        item.message,
                        style: getMediumStyle(
                          color: ColorManager.textSecondary,
                          fontSize: FontSize.s12,
                          height: AppSize.s1_4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
