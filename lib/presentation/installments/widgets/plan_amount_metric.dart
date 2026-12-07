import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/installments/widgets/installment_status_style.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class PlanAmountMetric extends StatelessWidget {
  final String label;
  final num amount;
  final Color color;

  const PlanAmountMetric({
    super.key,
    required this.label,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: getRegularStyle(
            color: ColorManager.textSecondary,
            fontSize: FontSize.s10,
          ),
        ),
        SizedBox(height: AppSize.s2.h),
        Text(
          '${InstallmentFormatters.formatAmount(amount)} ${AppStrings.egp}',
          style: getBoldStyle(color: color, fontSize: FontSize.s12),
        ),
      ],
    );
  }
}
