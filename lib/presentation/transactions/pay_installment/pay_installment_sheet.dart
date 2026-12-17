// ─────────────────────────────────────────────────────────────
// PayInstallmentSheet
// تأكيد سداد القسط — تطابق كامل مع الـ Figma design والمقاسات القياسية
// Mizan Design System
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/domain/model/transaction_by_id_mode/transaction_by_id_mode.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/transactions/pay_installment/pay_installment_cubit.dart';
import 'package:mizan/presentation/transactions/pay_installment/widgets/pay_installment_sheet.dart';

// ─────────────────────────────────────────────────────────────
// Public entry-point
// ─────────────────────────────────────────────────────────────

/// يعرض Bottom Sheet لتأكيد سداد القسط.
/// [onSuccess] يُستدعى بعد نجاح السداد لتحديث الشاشة الأم.
Future<void> showPayInstallmentSheet({
  required BuildContext context,
  required InstallmentbyidModel installment,
  required String contactName,
  String? transactionType,
  int? totalInstallments,
  required VoidCallback onSuccess,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: ColorManager.transparent,
    barrierColor: ColorManager.black.withAlpha(90),
    builder: (_) => BlocProvider<PayInstallmentCubit>(
      create: (_) => getIt<PayInstallmentCubit>(),
      child: PayInstallmentSheet(
        installment: installment,
        contactName: contactName,
        transactionType: transactionType,
        totalInstallments: totalInstallments,
        onSuccess: onSuccess,
      ),
    ),
  );
}

// ─────────────────────────────────────────────────────────────
// Private Sheet Widget
// ─────────────────────────────────────────────────────────────
