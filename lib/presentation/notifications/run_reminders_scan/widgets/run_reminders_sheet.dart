import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/notifications/run_reminders_scan/run_reminders_scan_cubit.dart';
import 'package:mizan/presentation/notifications/run_reminders_scan/run_reminders_scan_state.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'sheet_body.dart';

class RunRemindersSheet extends StatelessWidget {
  final VoidCallback onSuccess;

  const RunRemindersSheet({super.key, required this.onSuccess});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocListener<RunRemindersScanCubit, RunRemindersScanState>(
        listenWhen:
            (RunRemindersScanState previous, RunRemindersScanState current) =>
                previous.flowState != current.flowState ||
                (current.isSuccess &&
                    current.result != null &&
                    (!previous.isSuccess || previous.result != current.result)),
        listener: (BuildContext context, RunRemindersScanState state) {
          if (state.isSuccess && state.result != null) {
            FlowDialog.dismiss(context);
            final int count = state.result!.remindersProcessed;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${AppStrings.runRemindersDone}: $count ${AppStrings.runRemindersProcessedSuffix}',
                  style: getMediumStyle(
                    color: ColorManager.white,
                    fontSize: FontSize.s13,
                  ),
                ),
                backgroundColor: ColorManager.success,
                behavior: SnackBarBehavior.floating,
              ),
            );
            onSuccess();
            Navigator.of(context).pop();
            return;
          }
          FlowDialog.handle(context, state.flowState);
        },
        child: Container(
          decoration: BoxDecoration(
            color: ColorManager.surface,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.r28.r),
            ),
          ),
          padding: EdgeInsets.fromLTRB(
            AppPadding.p20.w,
            0,
            AppPadding.p20.w,
            MediaQuery.of(context).viewInsets.bottom + AppPadding.p24.h,
          ),
          child: const SheetBody(),
        ),
      ),
    );
  }
}
