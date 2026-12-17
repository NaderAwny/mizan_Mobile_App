// ─────────────────────────────────────────────────────────────
// InstallmentHistoryFilterTabs — Responsive Horizontal Filter Tabs
// Mizan Design System — Figma Node #2303:4184 compliant
// ─────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/use_case/installment/get_installments_history_use_case.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/installments/installments_history/widgets/filter_pill.dart';

class InstallmentFilterItem {
  final String statusKey;
  final String label;

  const InstallmentFilterItem({required this.statusKey, required this.label});
}

class InstallmentHistoryFilterTabs extends StatelessWidget {
  final String selectedStatus;
  final ValueChanged<String> onStatusSelected;

  const InstallmentHistoryFilterTabs({
    super.key,
    required this.selectedStatus,
    required this.onStatusSelected,
  });

  static const List<InstallmentFilterItem> _filters = <InstallmentFilterItem>[
    InstallmentFilterItem(
      statusKey: InstallmentHistoryStatus.all,
      label: AppStrings.allHistoryFilter,
    ),
    InstallmentFilterItem(
      statusKey: InstallmentHistoryStatus.overdue,
      label: AppStrings.overdueHistoryFilter,
    ),
    InstallmentFilterItem(
      statusKey: InstallmentHistoryStatus.dueToday,
      label: AppStrings.dueTodayHistoryFilter,
    ),
    InstallmentFilterItem(
      statusKey: InstallmentHistoryStatus.upcoming,
      label: AppStrings.upcomingHistoryFilter,
    ),
    InstallmentFilterItem(
      statusKey: InstallmentHistoryStatus.paid,
      label: AppStrings.paidHistoryFilter,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List<Widget>.generate(_filters.length, (int index) {
          final InstallmentFilterItem filter = _filters[index];
          final bool isSelected =
              filter.statusKey.toLowerCase() == selectedStatus.toLowerCase();

          return Padding(
            padding: EdgeInsets.only(
              left: index == _filters.length - AppPadding.p1
                  ? 0
                  : AppPadding.p8.w,
            ),
            child: FilterPill(
              label: filter.label,
              isSelected: isSelected,
              onTap: () => onStatusSelected(filter.statusKey),
            ),
          );
        }),
      ),
    );
  }
}
