// ─────────────────────────────────────────────────────────────
// InstallmentStatusStyle & Helpers
// Mizan Design System — Shared styling, tokens & formatters
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:mizan/app/utils/date_utils.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

/// Representation of visual styling tokens for installment badges, chips, and timeline dots
class InstallmentStatusStyle {
  final String label;
  final Color textColor;
  final Color backgroundColor;
  final Color borderColor;
  final Color dotColor;

  const InstallmentStatusStyle({
    required this.label,
    required this.textColor,
    required this.backgroundColor,
    required this.borderColor,
    required this.dotColor,
  });

  // Pre-defined static styles for performance and memory efficiency
  static const InstallmentStatusStyle paid = InstallmentStatusStyle(
    label: AppStrings.settledStatus,
    textColor: ColorManager.success,
    backgroundColor: ColorManager.successContainer,
    borderColor: ColorManager.c332D5C43,
    dotColor: ColorManager.success,
  );

  static const InstallmentStatusStyle overdue = InstallmentStatusStyle(
    label: AppStrings.overdueStatus,
    textColor: ColorManager.error,
    backgroundColor: ColorManager.errorContainer,
    borderColor: ColorManager.c339B3A2C,
    dotColor: ColorManager.error,
  );

  static const InstallmentStatusStyle dueToday = InstallmentStatusStyle(
    label: AppStrings.dueTodayStatus,
    textColor: ColorManager.secondary,
    backgroundColor: ColorManager.lightSecondary,
    borderColor: ColorManager.c33D1A153,
    dotColor: ColorManager.secondary,
  );

  static const InstallmentStatusStyle upcoming = InstallmentStatusStyle(
    label: AppStrings.upcomingStatus,
    textColor: ColorManager.textSecondary,
    backgroundColor: ColorManager.surfaceVariant,
    borderColor: ColorManager.border,
    dotColor: ColorManager.textTertiary,
  );

  static const InstallmentStatusStyle regular = InstallmentStatusStyle(
    label: AppStrings.regularStatus,
    textColor: ColorManager.primary,
    backgroundColor: ColorManager.lightPrimary,
    borderColor: ColorManager.c33C57B57,
    dotColor: ColorManager.primary,
  );
}

class InstallmentFormatters {
  static final intl.NumberFormat _amountFormat = intl.NumberFormat(
    '#,##0.##',
    'en',
  );
  static final intl.DateFormat _timelineDateFormat = intl.DateFormat(
    'dd/MM/yyyy',
  );

  static const List<String> _arabicMonths = <String>[
    AppStrings.transactionItemTileText9,
    AppStrings.transactionItemTileText10,
    AppStrings.transactionItemTileText11,
    AppStrings.transactionItemTileText12,
    AppStrings.transactionItemTileText13,
    AppStrings.transactionItemTileText14,
    AppStrings.transactionItemTileText15,
    AppStrings.transactionItemTileText16,
    AppStrings.transactionItemTileText17,
    AppStrings.transactionItemTileText18,
    AppStrings.transactionItemTileText19,
    AppStrings.transactionItemTileText20,
  ];

  static const List<String> _arabicOrdinals = <String>[
    AppStrings.installmentStatusStyleText1,
    AppStrings.installmentStatusStyleText2,
    AppStrings.installmentStatusStyleText3,
    AppStrings.installmentStatusStyleText4,
    AppStrings.installmentStatusStyleText5,
    AppStrings.installmentStatusStyleText6,
    AppStrings.installmentStatusStyleText7,
    AppStrings.installmentStatusStyleText8,
    AppStrings.installmentStatusStyleText9,
    AppStrings.installmentStatusStyleText10,
    AppStrings.installmentStatusStyleText11,
    AppStrings.installmentStatusStyleText12,
  ];

  /// Arabic ordinal label for installment indices (0 -> دفعة أولى, 1 -> دفعة ثانية)
  static String getOrdinal(int index) {
    if (index >= 0 && index < _arabicOrdinals.length) {
      return _arabicOrdinals[index];
    }
    return '${AppStrings.paymentCountSuffix} ${index + 1}';
  }

  /// Formatted amount string (e.g. "1,000" or "2,450.5")
  static String formatAmount(num? amount) {
    if (amount == null) return '0';
    return _amountFormat.format(amount);
  }

  /// Formatted date in Arabic format (e.g. "15 أكتوبر 2024")
  /// Uses [tryParseBusinessDate] so user-chosen due dates are never timezone-shifted.
  static String formatArabicDate(String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    final DateTime? dt = tryParseBusinessDate(raw);
    if (dt == null) return raw;
    final String month = _arabicMonths[(dt.month - 1).clamp(0, 11)];
    return '${dt.day} $month ${dt.year}';
  }

  /// Formatted date in short format (e.g. "15/10/2024")
  /// Uses [tryParseBusinessDate] so user-chosen due dates are never timezone-shifted.
  static String formatShortDate(String? raw) {
    if (raw == null || raw.isEmpty) return '—';
    final DateTime? dt = tryParseBusinessDate(raw);
    if (dt == null) return raw;
    return _timelineDateFormat.format(dt);
  }

  /// Today's date formatted as dd/MM/yyyy
  static String getTodayFormatted() {
    return _timelineDateFormat.format(DateTime.now());
  }

  /// Extracts 1 or 2 initials from a contact's name
  static String getInitials(String? name) {
    if (name == null || name.trim().isEmpty) {
      return AppStrings.transactionItemTileText7;
    }
    final List<String> parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2 && parts[0].isNotEmpty && parts[1].isNotEmpty) {
      final String first = parts[0].characters.first;
      final String second = parts[1].characters.first;
      return '$first $second';
    }
    return parts[0].characters.first;
  }
}

class InstallmentStatusHelper {
  /// Resolves status style for a plan in Dashboard
  static InstallmentStatusStyle getPlanStatusStyle({
    required bool isOverdue,
    required bool isDueToday,
    required String status,
  }) {
    if (isOverdue) return InstallmentStatusStyle.overdue;
    if (isDueToday) return InstallmentStatusStyle.dueToday;

    final String lower = status.toLowerCase();
    if (lower == 'paid' || lower == 'completed' || lower == 'closed') {
      return InstallmentStatusStyle.paid;
    }
    if (lower == 'overdue') return InstallmentStatusStyle.overdue;
    if (lower == 'duetoday' || lower == 'due_today') {
      return InstallmentStatusStyle.dueToday;
    }
    if (lower == 'upcoming' || lower == 'active' || lower == 'pending') {
      return InstallmentStatusStyle.regular;
    }
    return InstallmentStatusStyle.regular;
  }

  /// Resolves status style for a single installment in Dashboard plan row
  static InstallmentStatusStyle getDashboardInstallmentStyle({
    required bool isPaid,
    required int daysOverdue,
    required String status,
  }) {
    if (isPaid) return InstallmentStatusStyle.paid;
    if (daysOverdue > 0) return InstallmentStatusStyle.overdue;

    final String lower = status.toLowerCase();
    if (lower == 'paid') return InstallmentStatusStyle.paid;
    if (lower == 'overdue') return InstallmentStatusStyle.overdue;
    if (lower == 'duetoday' || lower == 'due_today') {
      return InstallmentStatusStyle.dueToday;
    }
    return InstallmentStatusStyle.upcoming;
  }

  /// Resolves status style for an item in History Timeline
  static InstallmentStatusStyle getHistoryItemStyle({
    required bool isPaid,
    required int daysOverdue,
    required String status,
  }) {
    if (isPaid) return InstallmentStatusStyle.paid;
    if (daysOverdue > 0) return InstallmentStatusStyle.overdue;

    final String lower = status.toLowerCase();
    if (lower == 'paid') return InstallmentStatusStyle.paid;
    if (lower == 'overdue') return InstallmentStatusStyle.overdue;
    if (lower == 'duetoday' || lower == 'due_today') {
      return InstallmentStatusStyle.dueToday;
    }
    return InstallmentStatusStyle.upcoming;
  }
}
