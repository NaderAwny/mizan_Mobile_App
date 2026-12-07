import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/installments_dashboard_model/installments_dashboard_model.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class InstallmentRow extends StatelessWidget {
  final String ordinal;
  final DashboardInstallmentModel installment;

  const InstallmentRow({
    super.key,
    required this.ordinal,
    required this.installment,
  });

  @override
  Widget build(BuildContext context) {
    final InstallmentStatusStyle itemStyle =
        InstallmentStatusHelper.getDashboardInstallmentStyle(
          isPaid: installment.isPaid,
          daysOverdue: installment.daysOverdue,
          status: installment.status,
        );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppPadding.p12.w,
        vertical: AppPadding.p8.h,
      ),
      child: Row(
        children: <Widget>[
          // Ordinal & Date
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  ordinal,
                  style: getSemiBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s12,
                  ),
                ),
                SizedBox(height: AppSize.s1.h),
                Text(
                  InstallmentFormatters.formatShortDate(installment.dueDate),
                  style: getRegularStyle(
                    color: ColorManager.textTertiary,
                    fontSize: FontSize.s10,
                  ),
                ),
              ],
            ),
          ),
          // Amount (+ / -)
          Text(
            installment.isPaid
                ? '+${InstallmentFormatters.formatAmount(installment.amount)} ${AppStrings.egp}'
                : '-${InstallmentFormatters.formatAmount(installment.amount)} ${AppStrings.egp}',
            style: getBoldStyle(
              color: installment.isPaid
                  ? ColorManager.success
                  : ColorManager.textPrimary,
              fontSize: FontSize.s12,
            ),
          ),
          SizedBox(width: AppSize.s10.w),
          // Status Chip
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: AppPadding.p8.w,
              vertical: AppPadding.p2.h,
            ),
            decoration: BoxDecoration(
              color: itemStyle.backgroundColor,
              borderRadius: BorderRadius.circular(AppRadius.r999.r),
            ),
            child: Text(
              itemStyle.label,
              style: getBoldStyle(
                color: itemStyle.textColor,
                fontSize: FontSize.s9,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
