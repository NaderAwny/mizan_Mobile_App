import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mizan/presentation/resources/color_manager.dart';

class RecentTransactionsLoadingState extends StatelessWidget {
  const RecentTransactionsLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 24.h),
      alignment: Alignment.center,
      child: const CircularProgressIndicator(
        color: ColorManager.primary,
        strokeWidth: 2.5,
      ),
    );
  }
}
