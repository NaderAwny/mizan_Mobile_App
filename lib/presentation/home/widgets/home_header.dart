import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_cubit.dart';
import 'package:mizan/presentation/notifications/notifications_cubit/notifications_state.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/home/widgets/header_icon_button.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class HomeHeader extends StatelessWidget {
  final String shopName;
  final String userName;

  const HomeHeader({
    super.key,
    this.shopName = AppStrings.homeDefaultShop,
    this.userName = AppStrings.homeWelcomeUser,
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
                  width: AppSize.s46.r,
                  height: AppSize.s46.r,
                  decoration: BoxDecoration(
                    color: ColorManager.lightPrimary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.primary.withAlpha(40),
                      width: AppSize.s1_5,
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: ColorManager.primary.withAlpha(18),
                        blurRadius: AppSize.s10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      IconAssets.store,
                      width: AppSize.s22.r,
                      height: AppSize.s22.r,
                      colorFilter: const ColorFilter.mode(
                        ColorManager.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),

              SizedBox(width: AppSize.s12.w),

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
                        SizedBox(width: AppSize.s6.w),
                        Container(
                          width: AppSize.s7.r,
                          height: AppSize.s7.r,
                          decoration: const BoxDecoration(
                            color: ColorManager.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSize.s2.h),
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
            HeaderIconButton(
              iconData: Icons.menu_rounded,
              onTap: () => Scaffold.of(context).openDrawer(),
            ),
            SizedBox(width: AppSize.s8.w),
            // Notifications Icon with Facebook-style Unread Badge
            BlocSelector<NotificationsCubit, NotificationsState, int>(
              selector: (NotificationsState state) => state.unreadCount,
              builder: (BuildContext context, int unreadCount) {
                return HeaderIconButton(
                  icon: IconAssets.bell,
                  badgeCount: unreadCount,
                  onTap: () {
                    context.push(Routes.notificationsRoute);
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
