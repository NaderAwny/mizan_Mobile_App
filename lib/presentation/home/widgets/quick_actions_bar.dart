import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/presentation/resources/assets_manager.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/home/widgets/quick_action_button.dart';

class QuickActionsBar extends StatelessWidget {
  const QuickActionsBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        // 1. بيع (Sale)
        Expanded(
          child: QuickActionButton(
            label: AppStrings.quickSale,
            icon: IconAssets.shoppingBag,
            bgColor: ColorManager.successContainer,
            accentColor: ColorManager.success,
            onTap: () {
              context.push(Routes.quickSaleRoute);
            },
          ),
        ),

        // 2. شراء (Purchase)
        Expanded(
          child: QuickActionButton(
            label: AppStrings.quickPurchase,
            icon: IconAssets.arrowUpRight,
            bgColor: ColorManager.errorContainer,
            accentColor: ColorManager.error,
            onTap: () {
              context.push(Routes.quickPurchaseRoute);
            },
          ),
        ),

        // 3. التسجيلات الصوتيه
        Expanded(
          child: QuickActionButton(
            label: AppStrings.voiceNotesTitle,
            icon: IconAssets.mic2,
            bgColor: ColorManager.lightSecondary,
            accentColor: ColorManager.secondary,
            onTap: () {
              context.push(Routes.voiceNotesListRoute);
            },
          ),
        ),

        // 4. تحصيل الاقساط
        Expanded(
          child: QuickActionButton(
            label: AppStrings.installmentsHistory,
            icon: IconAssets.receipt,
            bgColor: ColorManager.lightPrimary,
            accentColor: ColorManager.primary,
            onTap: () {
              context.push(Routes.installmentsHistoryRoute);
            },
          ),
        ),
      ],
    );
  }
}
