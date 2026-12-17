import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/notifications/run_reminders_scan/run_reminders_scan_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/notifications/run_reminders_scan/widgets/run_reminders_sheet.dart';

Future<void> showRunRemindersSheet({
  required BuildContext context,
  required VoidCallback onSuccess,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: ColorManager.transparent,
    barrierColor: ColorManager.black.withAlpha(90),
    builder: (_) => BlocProvider<RunRemindersScanCubit>(
      create: (_) => getIt<RunRemindersScanCubit>(),
      child: RunRemindersSheet(onSuccess: onSuccess),
    ),
  );
}
