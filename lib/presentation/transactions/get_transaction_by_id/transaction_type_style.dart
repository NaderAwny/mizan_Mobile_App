import 'package:flutter/material.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

class TransactionTypeStyle {
  const TransactionTypeStyle({required this.background, required this.text});
  final Color background;
  final Color text;
}

extension TransactionTypeStyleX on String? {
  TransactionTypeStyle get typeStyle {
    if (this == null) {
      return const TransactionTypeStyle(
        background: ColorManager.transactionTypeBg,
        text: ColorManager.transactionTypeText,
      );
    }
    final String lower = this!.toLowerCase();
    if (lower == 'collect' ||
        lower == AppStrings.quickCollect ||
        lower == 'sale' ||
        lower == AppStrings.quickSale) {
      return const TransactionTypeStyle(
        background: ColorManager.successContainer,
        text: ColorManager.success,
      );
    }
    if (lower == 'pay' ||
        lower == AppStrings.quickPay ||
        lower == 'purchase' ||
        lower == AppStrings.quickPurchase) {
      return const TransactionTypeStyle(
        background: ColorManager.errorContainer,
        text: ColorManager.error,
      );
    }
    return const TransactionTypeStyle(
      background: ColorManager.transactionTypeBg,
      text: ColorManager.transactionTypeText,
    );
  }
}
