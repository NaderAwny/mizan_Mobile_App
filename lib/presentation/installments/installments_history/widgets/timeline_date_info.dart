import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mizan/domain/model/installments_history_model/installments_history_model.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class TimelineDateInfo extends StatelessWidget {
  final InstallmentHistoryItemModel item;

  const TimelineDateInfo({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    if (item.isPaid) {
      final String dateToShow = item.paidAt.isNotEmpty
          ? item.paidAt
          : item.dueDate;
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgPicture.asset(
            IconAssets.checkCheck,
            width: AppSize.s13.r,
            height: AppSize.s13.r,
            colorFilter: const ColorFilter.mode(
              ColorManager.success,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: AppSize.s4.w),
          Flexible(
            child: Text(
              '${AppStrings.paidOnDate} ${InstallmentFormatters.formatShortDate(dateToShow)}',
              style: getMediumStyle(
                color: ColorManager.success,
                fontSize: FontSize.s11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

    if (item.daysOverdue > 0) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgPicture.asset(
            IconAssets.alertTriangle,
            width: AppSize.s12.r,
            height: AppSize.s12.r,
            colorFilter: const ColorFilter.mode(
              ColorManager.error,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: AppSize.s4.w),
          Flexible(
            child: Text(
              '${AppStrings.overdueDaysCount} ${item.daysOverdue} ${item.daysOverdue == 1 ? AppStrings.dayUnit : AppStrings.daysUnit}',
              style: getBoldStyle(
                color: ColorManager.error,
                fontSize: FontSize.s11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

    final String lower = item.status.toLowerCase();
    if (lower == 'duetoday' || lower == 'due_today') {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SvgPicture.asset(
            IconAssets.alarmClock,
            width: AppSize.s12.r,
            height: AppSize.s12.r,
            colorFilter: const ColorFilter.mode(
              ColorManager.secondary,
              BlendMode.srcIn,
            ),
          ),
          SizedBox(width: AppSize.s4.w),
          Flexible(
            child: Text(
              AppStrings.dueTodayStatus,
              style: getBoldStyle(
                color: ColorManager.secondary,
                fontSize: FontSize.s11,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SvgPicture.asset(
          IconAssets.calendar,
          width: AppSize.s12.r,
          height: AppSize.s12.r,
          colorFilter: const ColorFilter.mode(
            ColorManager.textTertiary,
            BlendMode.srcIn,
          ),
        ),
        SizedBox(width: AppSize.s4.w),
        Flexible(
          child: Text(
            InstallmentFormatters.formatShortDate(item.dueDate),
            style: getRegularStyle(
              color: ColorManager.textTertiary,
              fontSize: FontSize.s11,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
