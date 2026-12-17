import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/statistics/widgets/statistics_sections.dart';

class CostBar extends StatelessWidget {
  const CostBar({
    super.key,
    required this.label,
    required this.pct,
    required this.amount,
    required this.color,
  });

  final String label;
  final int pct;
  final double amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final String formattedAmount = StatisticsFormatters.amountFormat.format(
      amount,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Flexible(
              child: Text(
                '$pct% ($formattedAmount EGP)',
                style: getSemiBoldStyle(color: color, fontSize: FontSize.s11),
                textDirection: TextDirection.ltr,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: AppSize.s8.w),
            Flexible(
              child: Text(
                label,
                style: getMediumStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
        SizedBox(height: AppSize.s6.h),
        ClipRRect(
          borderRadius: AppBorderRadius.r100,
          child: LinearProgressIndicator(
            value: (pct / 100).clamp(0.0, 1.0),
            minHeight: AppSize.s7.h,
            backgroundColor: ColorManager.surfaceVariant,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
