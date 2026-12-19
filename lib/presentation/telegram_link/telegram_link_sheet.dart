import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/domain/model/raas/telegram_link.dart';
import 'package:mizan/domain/repository/raas/raas_repository.dart';
import 'package:mizan/presentation/common/widgets/scrollable_sheet.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// زرار/شيت «اربط تيليجرام العميل»: لينك + QR + حالة الربط والموافقة
/// وصحة الرقم. العميل لازم يدوس Start مرة واحدة، ومفيش إرسال من غير
/// رقم صحيح وربط وموافقة (TelegramLinkStatus.canSend).
Future<void> showCustomerTelegramLinkSheet(
  BuildContext context, {
  required String contactId,
  required String customerName,
  required String phoneNumber,
}) {
  return showMizanSheet<void>(
    context: context,
    builder: (BuildContext sheetContext) => _TelegramLinkBody(
      contactId: contactId,
      customerName: customerName,
      phoneNumber: phoneNumber,
    ),
  );
}

class _TelegramLinkBody extends StatefulWidget {
  final String contactId;
  final String customerName;
  final String phoneNumber;

  const _TelegramLinkBody({
    required this.contactId,
    required this.customerName,
    required this.phoneNumber,
  });

  @override
  State<_TelegramLinkBody> createState() => _TelegramLinkBodyState();
}

class _TelegramLinkBodyState extends State<_TelegramLinkBody> {
  TelegramLinkStatus _status = const TelegramLinkStatus();
  bool _loading = false;
  String? _error;

  RaasRepository get _repository => getIt<RaasRepository>();

  @override
  void initState() {
    super.initState();
    if (widget.contactId.trim().isEmpty) {
      _error = AppStrings.raasTelegramNoContact;
    } else {
      _refreshStatus();
    }
  }

  Future<void> _refreshStatus() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final result = await _repository.getCustomerTelegramStatus(
      widget.contactId,
      localPhone: widget.phoneNumber,
    );
    if (!mounted) return;
    result.fold(
      (failure) => setState(() {
        _loading = false;
        _error = failure.message;
      }),
      (TelegramLinkStatus status) => setState(() {
        _loading = false;
        _status = _status.mergedWith(status, localPhone: widget.phoneNumber);
      }),
    );
  }

  Future<void> _generateLink() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final result = await _repository.createCustomerTelegramLink(
      widget.contactId,
      localPhone: widget.phoneNumber,
    );
    if (!mounted) return;
    result.fold(
      (failure) => setState(() {
        _loading = false;
        _error = failure.message;
      }),
      (TelegramLinkStatus status) => setState(() {
        _loading = false;
        _status = _status.mergedWith(status, localPhone: widget.phoneNumber);
      }),
    );
  }

  Future<void> _revokeLink() async {
    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) => AlertDialog(
        title: const Text(AppStrings.raasTelegramRevokeTitle),
        content: const Text(AppStrings.raasTelegramRevokeBody),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.raasTelegramRevokeConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    final result = await _repository.revokeCustomerTelegramLink(
      widget.contactId,
      localPhone: widget.phoneNumber,
    );
    if (!mounted) return;
    result.fold(
      (failure) => setState(() {
        _loading = false;
        _error = failure.message;
      }),
      (TelegramLinkStatus status) {
        setState(() {
          _loading = false;
          // رد DELETE حالة كاملة: الربط والموافقة بيتصفّروا فوراً،
          // واللينك القديم ما يفضلش معروض بعد الإلغاء.
          _status = const TelegramLinkStatus().mergedWith(
            status,
            localPhone: widget.phoneNumber,
          );
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.raasTelegramRevoked)),
        );
      },
    );
  }

  String _formatExpiry(DateTime when) {
    final DateTime local = when.toLocal();
    String two(int v) => v.toString().padLeft(2, '0');
    return '${local.year}/${two(local.month)}/${two(local.day)} '
        '${two(local.hour)}:${two(local.minute)}';
  }

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(Icons.send_rounded, color: p.primary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                AppStrings.raasTelegramTitle,
                style: getBoldStyle(
                  color: p.textPrimary,
                  fontSize: FontSize.s18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          widget.customerName,
          style: getSemiBoldStyle(
            color: p.textSecondary,
            fontSize: FontSize.s14,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          AppStrings.raasTelegramHint,
          style: getRegularStyle(
            color: p.textSecondary,
            fontSize: FontSize.s14,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            _StatusChip(
              ok: _status.linked,
              label: _status.linked
                  ? AppStrings.raasTelegramLinked
                  : AppStrings.raasTelegramNotLinked,
            ),
            _StatusChip(
              ok: _status.consent,
              label: _status.consent
                  ? AppStrings.raasTelegramConsentYes
                  : AppStrings.raasTelegramConsentNo,
            ),
            _StatusChip(
              ok: _status.phoneValid,
              label: _status.phoneValid
                  ? AppStrings.raasTelegramPhoneOk
                  : AppStrings.raasTelegramPhoneBad,
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: _status.canSend ? p.successContainer : p.warningContainer,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: p.border),
          ),
          child: Text(
            _status.canSend
                ? AppStrings.raasTelegramReady
                : AppStrings.raasTelegramNotReady,
            style: getMediumStyle(
              color: p.textPrimary,
              fontSize: FontSize.s14,
            ),
          ),
        ),
        if (_loading) ...<Widget>[
          const SizedBox(height: 16),
          const Center(child: CircularProgressIndicator()),
          const SizedBox(height: 8),
          Center(
            child: Text(
              AppStrings.raasTelegramChecking,
              style: getRegularStyle(
                color: p.textSecondary,
                fontSize: FontSize.s12,
              ),
            ),
          ),
        ],
        if (_error != null) ...<Widget>[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: p.errorContainer,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: p.border),
            ),
            child: Text(
              _error!,
              style: getMediumStyle(color: p.error, fontSize: FontSize.s14),
            ),
          ),
        ],
        if (_status.hasUsableLink) ...<Widget>[
          const SizedBox(height: 18),
          Center(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: p.surface,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: p.border),
              ),
              child: QrImageView(
                data: _status.qrData!,
                size: 200,
                backgroundColor: p.surface,
                eyeStyle: QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: p.textPrimary,
                ),
                dataModuleStyle: QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: p.textPrimary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SelectableText(
            _status.deepLink!,
            textAlign: TextAlign.center,
            style: getRegularStyle(
              color: p.textSecondary,
              fontSize: FontSize.s12,
            ),
          ),
          if (_status.expiresAt != null) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              AppStrings.raasTelegramExpires(
                _formatExpiry(_status.expiresAt!),
              ),
              textAlign: TextAlign.center,
              style: getRegularStyle(
                color: p.textTertiary,
                fontSize: FontSize.s12,
              ),
            ),
          ],
          if (_status.instructions != null) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              _status.instructions!,
              textAlign: TextAlign.center,
              style: getRegularStyle(
                color: p.textSecondary,
                fontSize: FontSize.s12,
                height: 1.5,
              ),
            ),
          ],
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: _status.deepLink!),
              );
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text(AppStrings.raasTelegramCopied)),
              );
            },
            icon: const Icon(Icons.copy_rounded),
            label: const Text(AppStrings.raasTelegramCopy),
          ),
        ],
        const SizedBox(height: 14),
        FilledButton.icon(
          onPressed: _loading || widget.contactId.trim().isEmpty
              ? null
              : _generateLink,
          icon: const Icon(Icons.link_rounded),
          label: Text(
            _status.deepLink == null
                ? AppStrings.raasTelegramGenerate
                : AppStrings.raasTelegramRegenerate,
          ),
        ),
        const SizedBox(height: 8),
        TextButton.icon(
          onPressed: _loading || widget.contactId.trim().isEmpty
              ? null
              : _refreshStatus,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text(AppStrings.raasTelegramRefreshStatus),
        ),
        if (_status.linked || _status.consent)
          TextButton.icon(
            onPressed: _loading || widget.contactId.trim().isEmpty
                ? null
                : _revokeLink,
            icon: Icon(Icons.link_off_rounded, color: p.error),
            label: Text(
              AppStrings.raasTelegramRevoke,
              style: TextStyle(color: p.error),
            ),
          ),
        const SizedBox(height: 8),
        Text(
          AppStrings.raasTelegramNoSendRule,
          textAlign: TextAlign.center,
          style: getRegularStyle(
            color: p.textTertiary,
            fontSize: FontSize.s12,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool ok;
  final String label;

  const _StatusChip({required this.ok, required this.label});

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    final Color color = ok ? p.success : p.warning;
    return Chip(
      avatar: Icon(
        ok ? Icons.check_circle_rounded : Icons.schedule_rounded,
        size: 16,
        color: color,
      ),
      label: Text(label),
      visualDensity: VisualDensity.compact,
      backgroundColor: ok ? p.successContainer : p.warningContainer,
      side: BorderSide(color: p.border),
      labelStyle: TextStyle(color: p.textPrimary, fontSize: 12),
    );
  }
}
