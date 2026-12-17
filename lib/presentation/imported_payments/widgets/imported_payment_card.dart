import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:mizan/domain/model/imported_payment_model/imported_payment_model.dart';
import 'package:mizan/presentation/imported_payments/imported_payments_cubit/imported_payments_cubit.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/resources/values_manager.dart';

class ImportedPaymentCard extends StatelessWidget {
  final ImportedPayment item;
  final bool isProcessing;

  const ImportedPaymentCard({
    super.key,
    required this.item,
    this.isProcessing = false,
  });

  static final NumberFormat _amountFormat = NumberFormat('#,##0.##');

  bool get _isIncoming => item.direction.toLowerCase() == 'incoming';

  String get _providerLabel {
    switch (item.provider) {
      case 'VodafoneCash':
        return 'فودافون كاش';
      case 'InstaPay':
        return 'إنستاباي';
      case 'OrangeCash':
        return 'أورانج كاش';
      case 'EtisalatCash':
        return 'اتصالات كاش';
      case 'Bank':
        return 'تحويل بنكي';
      case 'Fawry':
        return 'فوري';
      default:
        return item.provider;
    }
  }

  String get _senderLabel {
    final String name = item.senderName?.trim() ?? '';
    if (name.isNotEmpty) return name;
    final String phone = item.senderPhone?.trim() ?? '';
    if (phone.isNotEmpty) return phone;
    return '';
  }

  String get _dateLabel {
    final DateTime? date = DateTime.tryParse(item.occurredAt)?.toLocal();
    if (date == null) return '';
    return DateFormat('d/M/yyyy hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final String sender = _senderLabel;
    final String suggestion = item.suggestedContactName?.trim() ?? '';
    final String reason = item.suggestionReason?.trim() ?? '';
    final String reference = item.externalReference?.trim() ?? '';

    return Container(
      margin: EdgeInsets.only(bottom: AppMargin.m12.h),
      padding: EdgeInsets.all(AppPadding.p16.r),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(AppRadius.r16.r),
        border: Border.all(color: ColorManager.border, width: AppSize.s1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(
                _isIncoming
                    ? Icons.south_west_rounded
                    : Icons.north_east_rounded,
                color: _isIncoming
                    ? ColorManager.brandGreen
                    : ColorManager.primary,
                size: AppSize.s20.r,
              ),
              SizedBox(width: AppSize.s8.w),
              Expanded(
                child: Text(
                  '${_amountFormat.format(item.amount)} ${AppStrings.currencyEgp}',
                  style: getBoldStyle(
                    color: ColorManager.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
              ),
              Text(
                _isIncoming
                    ? AppStrings.importedPaymentsIncoming
                    : AppStrings.importedPaymentsOutgoing,
                style: getMediumStyle(
                  color: ColorManager.textSecondary,
                  fontSize: FontSize.s11,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSize.s8.h),
          Text(
            sender.isEmpty
                ? _providerLabel
                : '$_providerLabel — ${AppStrings.importedPaymentsFromPrefix} $sender',
            style: getRegularStyle(
              color: ColorManager.textSecondary,
              fontSize: FontSize.s12,
            ),
          ),
          if (_dateLabel.isNotEmpty) ...<Widget>[
            SizedBox(height: AppSize.s4.h),
            Text(
              _dateLabel,
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s11,
              ),
            ),
          ],
          if (reference.isNotEmpty) ...<Widget>[
            SizedBox(height: AppSize.s4.h),
            Text(
              '${AppStrings.importedPaymentsReferencePrefix}: $reference',
              style: getRegularStyle(
                color: ColorManager.textSecondary,
                fontSize: FontSize.s11,
              ),
            ),
          ],
          if (suggestion.isNotEmpty) ...<Widget>[
            SizedBox(height: AppSize.s8.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppPadding.p12.r),
              decoration: BoxDecoration(
                color: ColorManager.lightSecondary,
                borderRadius: BorderRadius.circular(AppRadius.r12.r),
              ),
              child: Text(
                reason.isEmpty
                    ? '${AppStrings.importedPaymentsSuggestedPrefix} $suggestion'
                    : '${AppStrings.importedPaymentsSuggestedPrefix} $suggestion — $reason',
                style: getMediumStyle(
                  color: ColorManager.textPrimary,
                  fontSize: FontSize.s12,
                ),
              ),
            ),
          ],
          SizedBox(height: AppSize.s12.h),
          Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton(
                  onPressed: isProcessing
                      ? null
                      : () => context.read<ImportedPaymentsCubit>().confirm(item),
                  child: Text(AppStrings.importedPaymentsConfirm),
                ),
              ),
              SizedBox(width: AppSize.s8.w),
              Expanded(
                child: OutlinedButton(
                  onPressed: isProcessing
                      ? null
                      : () => context.read<ImportedPaymentsCubit>().ignore(item),
                  child: Text(AppStrings.importedPaymentsIgnore),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
