import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mizan/domain/model/contact_model.dart';
import 'package:mizan/presentation/customers/widgets/contact_financial_summary_card.dart';
import 'package:mizan/presentation/customers/widgets/contact_profile_header.dart';
import 'package:mizan/presentation/customers/widgets/contact_transaction_tile.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';
import 'package:mizan/presentation/transactions/get_transaction_by_id/transaction_by_id_view.dart';

class ContactProfileContent extends StatelessWidget {
  final ContactProfile profile;
  final VoidCallback onAddTransaction;

  const ContactProfileContent({
    super.key,
    required this.profile,
    required this.onAddTransaction,
  });

  @override
  Widget build(BuildContext context) {
    final List<ContactTransaction> transactions = profile.transactions;

    return CustomScrollView(
      scrollCacheExtent: const ScrollCacheExtent.pixels(600),
      physics: const BouncingScrollPhysics(),
      slivers: <Widget>[
        SliverToBoxAdapter(child: ContactProfileHeader(profile: profile)),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: 16.h),
                ContactFinancialSummaryCard(
                  totalTransactions: profile.totalTransactions,
                  totalAmount: profile.totalAmount,
                ),
                SizedBox(height: 16.h),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Container(
                        height: 46.h,
                        decoration: BoxDecoration(
                          color: ColorManager.successContainer,
                          borderRadius: BorderRadius.circular(AppRadius.r14.r),
                        ),
                        child: Material(
                          color: ColorManager.transparent,
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(
                              AppRadius.r14.r,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  AppStrings.whatsapp,
                                  style: getBoldStyle(
                                    color: ColorManager.success,
                                    fontSize: FontSize.s13,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(
                                  Icons.chat_outlined,
                                  color: ColorManager.success,
                                  size: 18.r,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Container(
                        height: 46.h,
                        decoration: BoxDecoration(
                          color: ColorManager.surfaceVariant,
                          borderRadius: BorderRadius.circular(AppRadius.r14.r),
                          border: Border.all(
                            color: ColorManager.border,
                            width: 1,
                          ),
                        ),
                        child: Material(
                          color: ColorManager.transparent,
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(
                              AppRadius.r14.r,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  AppStrings.call,
                                  style: getBoldStyle(
                                    color: ColorManager.textPrimary,
                                    fontSize: FontSize.s13,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Icon(
                                  Icons.phone_outlined,
                                  color: ColorManager.textPrimary,
                                  size: 18.r,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                if (profile.notes.trim().isNotEmpty) ...<Widget>[
                  SizedBox(height: 16.h),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 14.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.surface,
                      borderRadius: BorderRadius.circular(AppRadius.r16.r),
                      border: Border.all(
                        color: ColorManager.border,
                        width: 1.2,
                      ),
                      boxShadow: const <BoxShadow>[
                        BoxShadow(
                          color: ColorManager.shadowWarm,
                          offset: Offset(0, 2),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Container(
                              padding: EdgeInsets.all(6.r),
                              decoration: BoxDecoration(
                                color: ColorManager.lightPrimary,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.r8.r,
                                ),
                              ),
                              child: Icon(
                                Icons.sticky_note_2_outlined,
                                color: ColorManager.primary,
                                size: 16.r,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            Text(
                              'ملاحظات',
                              style: getBoldStyle(
                                color: ColorManager.textPrimary,
                                fontSize: FontSize.s13,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        Text(
                          profile.notes.trim(),
                          style: getRegularStyle(
                            color: ColorManager.textSecondary,
                            fontSize: FontSize.s13,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                SizedBox(height: 24.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Text(
                      AppStrings.recentTransactions,
                      style: getBoldStyle(
                        color: ColorManager.textPrimary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: onAddTransaction,
                      icon: const Icon(
                        Icons.add_circle_outline_rounded,
                        size: 18,
                      ),
                      label: Text(
                        'إضافة عملية',
                        style: getBoldStyle(
                          color: ColorManager.primary,
                          fontSize: FontSize.s13,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
              ],
            ),
          ),
        ),
        if (transactions.isEmpty)
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            sliver: SliverToBoxAdapter(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(24.r),
                decoration: BoxDecoration(
                  color: ColorManager.surface,
                  borderRadius: BorderRadius.circular(AppRadius.r16.r),
                  border: Border.all(color: ColorManager.border),
                ),
                child: Center(
                  child: Text(
                    AppStrings.noTransactionsTitle,
                    style: getMediumStyle(
                      color: ColorManager.textSecondary,
                      fontSize: FontSize.s13,
                    ),
                  ),
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            sliver: SliverList.builder(
              itemCount: transactions.length,
              itemBuilder: (BuildContext ctx, int index) {
                final ContactTransaction tx = transactions[index];
                return ContactTransactionTile(
                  key: ValueKey<String>(tx.id),
                  transaction: tx,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            TransactionDetailsView(
                              id: tx.id,
                              transactionId: tx.id,
                            ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        SliverToBoxAdapter(child: SizedBox(height: 40.h)),
      ],
    );
  }
}
