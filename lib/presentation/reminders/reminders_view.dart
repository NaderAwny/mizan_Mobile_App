import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/domain/model/reminder_model/reminder_model.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/reminders/reminders_cubit/reminders_cubit.dart';
import 'package:mizan/presentation/reminders/reminders_cubit/reminders_state.dart';
import 'package:mizan/presentation/reminders/widgets/reminder_queue_card.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class RemindersView extends StatelessWidget {
  const RemindersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RemindersCubit>.value(
      value: getIt<RemindersCubit>()..getTodayQueue(),
      child: const _RemindersScreen(),
    );
  }
}

class _RemindersScreen extends StatelessWidget {
  const _RemindersScreen();

  @override
  Widget build(BuildContext context) {
    return BlocListener<RemindersCubit, RemindersState>(
      listenWhen: (RemindersState prev, RemindersState curr) =>
          prev.flowState != curr.flowState,
      listener: (BuildContext context, RemindersState state) {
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
                  onPressed: () => context.popOrGo(Routes.homeRoute),
                ),
              ),
            ),
            title: Column(
              children: <Widget>[
                Text(
                  AppStrings.remindersTitle,
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                SizedBox(height: AppSize.s2.h),
                Text(
                  AppStrings.remindersSubtitle,
                  style: getRegularStyle(
                    color: ColorManager.textSecondary,
                    fontSize: FontSize.s11,
                  ),
                ),
              ],
            ),
            actions: <Widget>[
              IconButton(
                icon: Icon(
                  Icons.settings_outlined,
                  color: ColorManager.textPrimary,
                  size: AppSize.s20.r,
                ),
                tooltip: AppStrings.reminderSettingsTitle,
                onPressed: () => context.push(Routes.reminderSettingsRoute),
              ),
              SizedBox(width: AppSize.s6.w),
            ],
          ),
          body: BlocBuilder<RemindersCubit, RemindersState>(
            buildWhen: (RemindersState prev, RemindersState curr) =>
                prev.flowState != curr.flowState ||
                prev.data != curr.data ||
                prev.processingIds != curr.processingIds,
            builder: (BuildContext context, RemindersState state) {
              final List<ReminderQueueItem> items =
                  state.data ?? <ReminderQueueItem>[];
              final Widget content = RefreshIndicator(
                color: ColorManager.primary,
                backgroundColor: ColorManager.surface,
                onRefresh: () =>
                    context.read<RemindersCubit>().getTodayQueue(silent: true),
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.all(AppPadding.p16.r),
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    final ReminderQueueItem item = items[index];
                    return ReminderQueueCard(
                      item: item,
                      isProcessing: state.processingIds.contains(item.id),
                    );
                  },
                ),
              );
              return state.flowState?.renderFullScreen(
                    context,
                    content: content,
                    onRetry: () =>
                        context.read<RemindersCubit>().getTodayQueue(),
                  ) ??
                  content;
            },
          ),
        ),
      ),
    );
  }
}
