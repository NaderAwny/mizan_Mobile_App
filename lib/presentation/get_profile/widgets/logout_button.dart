import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/logout/logout_cubit/logout_cubit.dart';
import 'package:mizan/presentation/logout/logout_cubit/logout_state.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Logout Button
// ─────────────────────────────────────────────────────────────────────────────
class LogoutButton extends StatelessWidget {
  const LogoutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<LogoutCubit, LogoutState, bool>(
      selector: (LogoutState state) => state.flowState is LoadingState,
      builder: (BuildContext ctx, bool isLoading) {
        return SizedBox(
          width: double.infinity,
          height: AppSize.s52.h,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ColorManager.errorContainer,
              borderRadius: BorderRadius.circular(AppRadius.r14.r),
              border: Border.all(color: ColorManager.error.withAlpha(80)),
            ),
            child: TextButton(
              onPressed: isLoading ? null : () => _showLogoutDialog(ctx),
              style: TextButton.styleFrom(
                foregroundColor: ColorManager.error,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.r14.r),
                ),
                padding: EdgeInsets.zero,
              ),
              child: isLoading
                  ? SizedBox(
                      width: AppSize.s20.r,
                      height: AppSize.s20.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: AppSize.s2,
                        color: ColorManager.error,
                      ),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        SvgPicture.asset(
                          IconAssets.lock,
                          width: AppSize.s18.r,
                          height: AppSize.s18.r,
                          colorFilter: const ColorFilter.mode(
                            ColorManager.error,
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(width: AppSize.s8.w),
                        Text(
                          AppStrings.profileLogout,
                          style: getBoldStyle(
                            color: ColorManager.error,
                            fontSize: FontSize.s15,
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogCtx) => AlertDialog(
        backgroundColor: ColorManager.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.r20.r),
        ),
        title: Text(
          AppStrings.profileLogoutConfirmTitle,
          textAlign: TextAlign.center,
          style: getBoldStyle(
            color: ColorManager.textPrimary,
            fontSize: FontSize.s17,
          ),
        ),
        content: Text(
          AppStrings.profileLogoutConfirmMsg,
          textAlign: TextAlign.center,
          style: getRegularStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s14,
            height: AppSize.s1_5,
          ),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: <Widget>[
          Row(
            children: <Widget>[
              OutlinedButton(
                onPressed: () => Navigator.of(dialogCtx).pop(),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ColorManager.textSecondary,
                  side: const BorderSide(color: ColorManager.border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.r12.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: AppPadding.p12.h),
                ),
                child: const Text(AppStrings.cancel),
              ),

              SizedBox(width: AppSize.s20.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(dialogCtx).pop();
                    context.read<LogoutCubit>().logout();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.error,
                    foregroundColor: ColorManager.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.r12.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: AppPadding.p12.h),
                    elevation: 0,
                  ),

                  child: Text(
                    AppStrings.profileLogout,
                    style: getBoldStyle(
                      color: ColorManager.white,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
