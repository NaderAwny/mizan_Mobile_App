import '../resources/strings_manager.dart';

class QuickTransactionArgs {
  final String? contactId;
  final String? contactName;
  final bool isVip;
  final String? initialType; // "Sale" or "Purchase"

  const QuickTransactionArgs({
    this.contactId,
    this.contactName,
    this.isVip = false,
    this.initialType,
  });
}

String formatArabicDate(DateTime date) {
  const List<String> months = <String>[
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
  return "${date.day} ${months[date.month - 1]} ${date.year}";
}

String formatNumericDate(DateTime date) {
  return "${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}";
}
