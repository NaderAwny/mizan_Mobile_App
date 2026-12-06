import 'package:freezed_annotation/freezed_annotation.dart';

part 'installments_dashboard_model.freezed.dart';

@freezed
abstract class DashboardInstallmentModel with _$DashboardInstallmentModel {
  const factory DashboardInstallmentModel({
    @Default('') String installmentId,
    @Default(0) num amount,
    @Default('') String dueDate,
    @Default(false) bool isPaid,
    @Default('') String paidAt, // "" when null
    @Default('') String status, // "Paid" | "Pending" | "Overdue" ...
    @Default(0) int daysOverdue,
  }) = _DashboardInstallmentModel;
}

@freezed
abstract class InstallmentPlanModel with _$InstallmentPlanModel {
  const InstallmentPlanModel._();

  const factory InstallmentPlanModel({
    @Default('') String transactionId,
    @Default('') String contactId,
    @Default('') String contactName,
    @Default('') String phoneNumber,
    @Default(0) num totalAmount,
    @Default(0) num remainingAmount,
    @Default(0) int totalInstallmentsCount,
    @Default(0) int paidInstallmentsCount,
    @Default('') String nextDueDate, // "" when all paid
    @Default('') String status, // "Overdue" | "DueToday" | "Upcoming" ...
    @Default(false) bool isOverdue,
    @Default(false) bool isDueToday,
    @Default(0) int daysOverdue,
    @Default(<DashboardInstallmentModel>[])
    List<DashboardInstallmentModel> installments,
  }) = _InstallmentPlanModel;

  /// المبلغ المسدد فعلياً (للعرض بجانب "مسدد")
  num get paidAmount => totalAmount - remainingAmount;

  /// نسبة التقدم من 0.0 إلى 1.0 (للـ progress bar)
  double get progress {
    if (totalAmount <= 0) return 0;
    return (paidAmount / totalAmount).clamp(0.0, 1.0).toDouble();
  }
}

@freezed
abstract class InstallmentsDashboardModel with _$InstallmentsDashboardModel {
  const factory InstallmentsDashboardModel({
    @Default(0) num totalOverdueAmount,
    @Default(0) num totalDueTodayAmount,
    @Default(0) num totalUpcomingAmount,
    @Default(0) num totalPaidAmount,
    @Default(0) int totalDebtsCount,
    @Default(<InstallmentPlanModel>[]) List<InstallmentPlanModel> plans,
  }) = _InstallmentsDashboardModel;
}
