import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_state.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/routes_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class HomeHeader extends StatelessWidget {
  final String shopName;
  final String userName;

  const HomeHeader({
    super.key,
    this.shopName = "محل ميزان التجاري",
    this.userName = "مرحباً بك",
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        // User & Shop Profile Section (Right side in RTL)
        Expanded(
          child: Row(
            children: <Widget>[
              // Store / Avatar Profile Box - Tapping opens Drawer
              GestureDetector(
                child: Container(
                  width: 46.r,
                  height: 46.r,
                  decoration: BoxDecoration(
                    color: ColorManager.lightPrimary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.primary.withAlpha(40),
                      width: 1.5,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: ColorManager.primary.withAlpha(18),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      IconAssets.store,
                      width: 22.r,
                      height: 22.r,
                      colorFilter: const ColorFilter.mode(
                        ColorManager.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 12.w),

              // Greeting & Shop Name
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Text(
                          userName,
                          style: getMediumStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s12,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Container(
                          width: 7.r,
                          height: 7.r,
                          decoration: const BoxDecoration(
                            color: ColorManager.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      shopName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Action Icons: Drawer Menu & Notifications Bell with Unread Badge
        Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            // Drawer Menu Button
            _HeaderIconButton(
              iconData: Icons.menu_rounded,
              onTap: () => Scaffold.of(context).openDrawer(),
            ),
            SizedBox(width: 8.w),
            // Notifications Icon with Facebook-style Unread Badge
            BlocSelector<NotificationsCubit, NotificationsState, int>(
              selector: (NotificationsState state) => state.unreadCount,
              builder: (BuildContext context, int unreadCount) {
                return _HeaderIconButton(
                  icon: IconAssets.bell,
                  badgeCount: unreadCount,
                  onTap: () {
                    Navigator.pushNamed(context, Routes.notificationsRoute);
                  },
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _HeaderIconButton extends StatelessWidget {
  final String? icon;
  final IconData? iconData;
  final int badgeCount;
  final VoidCallback onTap;

  const _HeaderIconButton({
    this.icon,
    this.iconData,
    this.badgeCount = 0,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorManager.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.r12.r),
        child: Container(
          width: 42.r,
          height: 42.r,
          decoration: BoxDecoration(
            color: ColorManager.surface,
            borderRadius: BorderRadius.circular(AppRadius.r12.r),
            border: Border.all(color: ColorManager.border, width: 1.0),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: ColorManager.black.withAlpha(8),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: <Widget>[
              if (icon != null)
                SvgPicture.asset(
                  icon!,
                  width: 20.r,
                  height: 20.r,
                  colorFilter: const ColorFilter.mode(
                    ColorManager.textPrimary,
                    BlendMode.srcIn,
                  ),
                )
              else if (iconData != null)
                Icon(iconData, size: 22.r, color: ColorManager.textPrimary),
              if (badgeCount > 0)
                Positioned(
                  top: 2.r,
                  right: 2.r,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: badgeCount > 9 ? 4.w : 1.w,
                      vertical: 1.h,
                    ),
                    constraints: BoxConstraints(
                      minWidth: 16.r,
                      minHeight: 16.r,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE41E3F), // Red badge (Facebook red)
                      borderRadius: BorderRadius.circular(9.r),
                      border: Border.all(
                        color: ColorManager.surface,
                        width: 1.5.r,
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: const Color(0xFFE41E3F).withValues(alpha: 0.45),
                          blurRadius: 4.r,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        badgeCount > 99 ? '99+' : '$badgeCount',
                        style: TextStyle(
                          color: ColorManager.white,
                          fontSize: badgeCount > 99 ? 8.sp : 9.5.sp,
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
