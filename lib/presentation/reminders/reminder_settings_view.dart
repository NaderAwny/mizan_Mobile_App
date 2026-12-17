import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/reminder_settings_cubit/reminder_settings_cubit.dart';
import 'package:mizan/presentation/reminders/reminder_settings_cubit/reminder_settings_state.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

/// إعدادات التذكيرات — اليدوي المجاني افتراضياً،
/// والتلقائي الرسمي اختياري ومقفل لحد ما الباك إند يفعّله.
class ReminderSettingsView extends StatelessWidget {
  const ReminderSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ReminderSettingsCubit>.value(
      value: getIt<ReminderSettingsCubit>()..load(),
      child: const _ReminderSettingsScreen(),
    );
  }
}

class _ReminderSettingsScreen extends StatelessWidget {
  const _ReminderSettingsScreen();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReminderSettingsCubit, ReminderSettingsState>(
      listenWhen:
          (ReminderSettingsState prev, ReminderSettingsState curr) =>
              prev.flowState != curr.flowState,
      listener: (BuildContext context, ReminderSettingsState state) {
        FlowDialog.handle(context, state.flowState);
      },
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: ColorManager.background,
          appBar: AppBar(
            backgroundColor: ColorManager.surface,
            elevation: 0,
            scrolledUnderElevation: 0,
            centerTitle: true,
            leading: Padding(
              padding: EdgeInsets.all(AppPadding.p8.r),
              child: Container(
                decoration: BoxDecoration(
                  color: ColorManager.surfaceVariant,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ColorManager.border,
                    width: AppSize.s1,
                  ),
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: ColorManager.textPrimary,
                    size: AppSize.s16.r,
                  ),
                  onPressed: () => context.popOrGo(Routes.remindersRoute),
                ),
              ),
            ),
            title: Column(
              children: <Widget>[
                Text(
                  AppStrings.reminderSettingsTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                SizedBox(height: AppSize.s2.h),
                Text(
                  AppStrings.reminderSettingsSubtitle,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                ),
              ],
            ),
          ),
          body: BlocBuilder<ReminderSettingsCubit, ReminderSettingsState>(
            builder: (BuildContext context, ReminderSettingsState state) {
              final bool automaticAvailable =
                  state.settings?.isAutomaticAvailable ?? false;
              final Widget content = ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(AppPadding.p16.r),
                children: <Widget>[
                  _ModeCard(
                    icon: Icons.chat_outlined,
                    title: AppStrings.reminderSettingsManualTitle,
                    body: AppStrings.reminderSettingsManualBody,
                    isSelected: state.selectedMode == 'manual',
                    isEnabled: true,
                    onTap: () => context
                        .read<ReminderSettingsCubit>()
                        .selectMode('manual'),
                  ),
                  SizedBox(height: AppSize.s12.h),
                  _ModeCard(
                    icon: Icons.smart_toy_outlined,
                    title: AppStrings.reminderSettingsAutoTitle,
                    body: AppStrings.reminderSettingsAutoBody,
                    footer: !state.serverStatusKnown
                        ? AppStrings.reminderSettingsServerUnknown
                        : automaticAvailable
                        ? AppStrings.reminderSettingsAutoAvailable
                        : AppStrings.reminderSettingsAutoLocked,
                    isSelected: state.isAutomaticActive,
                    isEnabled: automaticAvailable,
                    onTap: automaticAvailable
                        ? () => context
                              .read<ReminderSettingsCubit>()
                              .selectMode('automatic')
                        : null,
                  ),
                  SizedBox(height: AppSize.s16.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(AppPadding.p14.r),
                    decoration: BoxDecoration(
                      color: ColorManager.warningContainer,
                      borderRadius: BorderRadius.circular(AppRadius.r14.r),
                      border: Border.all(color: ColorManager.warningBorder),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          Icons.info_outline_rounded,
                          color: ColorManager.warning,
                          size: AppSize.s18.r,
                        ),
                        SizedBox(width: AppSize.s8.w),
                        Expanded(
                          child: Text(
                            AppStrings.reminderSettingsOptInNote,
                            style: getRegularStyle(
                              color: ColorManager.textSecondary,
                              fontSize: FontSize.s12,
                              height: AppSize.s1_4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
              return state.flowState?.renderFullScreen(
                    context,
                    content: content,
                    onRetry: () => context.read<ReminderSettingsCubit>().load(),
                  ) ??
                  content;
            },
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;
  final String? footer;
  final bool isSelected;
  final bool isEnabled;
  final VoidCallback? onTap;

  const _ModeCard({
    required this.icon,
    required this.title,
    required this.body,
    this.footer,
    required this.isSelected,
    required this.isEnabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ColorManager.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppPadding.p16.r),
          decoration: BoxDecoration(
            color: isSelected
                ? ColorManager.successContainer
                : ColorManager.surface,
            borderRadius: BorderRadius.circular(AppRadius.r16.r),
            border: Border.all(
              color: isSelected ? ColorManager.success : ColorManager.border,
              width: isSelected ? AppSize.s1_2 : AppSize.s1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(
                    icon,
                    color: isEnabled
                        ? ColorManager.success
                        : ColorManager.textTertiary,
                    size: AppSize.s20.r,
                  ),
                  SizedBox(width: AppSize.s8.w),
                  Expanded(
                    child: Text(
                      title,
                      style: getBoldStyle(
                        color: isEnabled
                            ? ColorManager.textPrimary
                            : ColorManager.textTertiary,
                        fontSize: FontSize.s14,
                      ),
                    ),
                  ),
                  if (isSelected)
                    Text(
                      AppStrings.reminderSettingsSelected,
                      style: getBoldStyle(
                        color: ColorManager.success,
                        fontSize: FontSize.s11,
                      ),
                    )
                  else if (!isEnabled)
                    Icon(
                      Icons.lock_outline_rounded,
                      color: ColorManager.textTertiary,
                      size: AppSize.s16.r,
                    ),
                ],
              ),
              SizedBox(height: AppSize.s8.h),
              Text(
                body,
                style: getRegularStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s12,
                  height: AppSize.s1_4,
                ),
              ),
              if (footer != null) ...<Widget>[
                SizedBox(height: AppSize.s8.h),
                Text(
                  footer!,
                  style: getMediumStyle(
                    color: ColorManager.warning,
                    fontSize: FontSize.s12,
                    height: AppSize.s1_4,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
