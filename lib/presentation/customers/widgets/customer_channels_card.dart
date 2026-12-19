import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/company_flow/company_flow_icons.dart';
import 'package:mizan/presentation/company_flow/company_flow_models.dart';
import 'package:mizan/presentation/company_flow/company_flow_service.dart';
import 'package:mizan/presentation/company_flow/company_models.dart';
import 'package:mizan/presentation/resources/color_manager.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

/// قنوات العميل في تفاصيله: كارت عميل QR (إشعارات Firebase مجانية بعد
/// موافقة العميل) وربط Telegram بـ Start مرة واحدة.
/// الحالة تظهر بصراحة: غير مفعّلة لحد ما السيرفر/العميل يؤكدوا.
class CustomerChannelsCard extends StatefulWidget {
  final String contactId;
  final String contactName;

  const CustomerChannelsCard({
    super.key,
    required this.contactId,
    required this.contactName,
  });

  @override
  State<CustomerChannelsCard> createState() => _CustomerChannelsCardState();
}

class _CustomerChannelsCardState extends State<CustomerChannelsCard> {
  CustomerCardLink? _cardLink;
  TelegramLinkCode? _telegramLink;
  TelegramStatus? _telegramStatus;
  bool _telegramChecked = false;
  bool _busyCard = false;
  bool _busyTelegram = false;
  String _note = '';

  CompanyFlowService get _service => CompanyFlowService(getIt<Dio>());

  @override
  void initState() {
    super.initState();
    _checkTelegram();
  }

  Future<void> _checkTelegram() async {
    try {
      final TelegramStatus status = await _service.telegramStatus();
      if (mounted) {
        setState(() {
          _telegramStatus = status;
          _telegramChecked = true;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _telegramChecked = true);
    }
  }

  Future<void> _makeCard() async {
    setState(() {
      _busyCard = true;
      _note = '';
    });
    try {
      final CustomerCardLink link =
          await _service.createCustomerCardLink(widget.contactId);
      if (!mounted) return;
      setState(() {
        _cardLink = link;
        if (link.qrData.isEmpty) {
          _note = 'السيرفر ما رجعش رابط كارت، جرّب تاني.';
        }
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => _note =
              'ما قدرتش أعمل كارت العميل من السيرفر دلوقتي. '
              'القناة تعتبر غير مفعّلة لحد ما الرابط يطلع فعلًا.',
        );
      }
    } finally {
      if (mounted) setState(() => _busyCard = false);
    }
  }

  Future<void> _makeTelegram() async {
    setState(() {
      _busyTelegram = true;
      _note = '';
    });
    try {
      final TelegramLinkCode link =
          await _service.telegramLinkCode(contactId: widget.contactId);
      if (!mounted) return;
      setState(() {
        _telegramLink = link;
        if (link.qrData.isEmpty && link.code.isEmpty) {
          _note = 'السيرفر ما رجعش كود ربط Telegram، جرّب تاني.';
        }
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => _note =
              'ما قدرتش أجيب كود ربط Telegram من السيرفر. '
              'Telegram غير مفعّلة للعميل ده لحد ما الربط يتم فعلًا.',
        );
      }
    } finally {
      if (mounted) setState(() => _busyTelegram = false);
    }
  }

  Future<void> _copy(String text, String what) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (mounted) setState(() => _note = 'اتنسخ $what.');
  }

  Future<void> _share(String text) async {
    await SharePlus.instance.share(ShareParams(text: text));
  }

  @override
  Widget build(BuildContext context) {
    final TelegramStatus? tg = _telegramStatus;
    final String telegramState = !_telegramChecked
        ? 'بتأكد من حالة Telegram…'
        : tg == null
            ? 'حالة Telegram غير مؤكدة من السيرفر — اعتبرها غير مفعّلة.'
            : tg.isActive
                ? 'Telegram مفعّلة ومربوطة حسب السيرفر.'
                : tg.botConfigured == true
                    ? 'البوت جاهز بس العميل لسه ما ربطش (لازم يدوس Start مرة واحدة).'
                    : 'Telegram غير مفعّلة لسه على السيرفر.';
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'قنوات العميل المجانية',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          const Text(
            'العميل يصور QR مرة واحدة عند الشراء ويوافق على الإشعارات، '
            'وبعدها الشركة تقدر تذكّره ويرد: هدفع بكرة / دفعت / عندي ظرف. '
            'مفيش إرسال من غير ربط وموافقة.',
            style: TextStyle(
              color: ColorManager.textSecondary,
              height: 1.6,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 14),
          _channelBlock(
            type: CompanyFlowNodeType.customerCard,
            title: 'كارت العميل (QR)',
            state: _cardLink == null
                ? 'لسه ما اتعملش رابط لهذا العميل.'
                : 'الرابط جاهز — العميل يصوره ويفعّل الإشعارات بنفسه.',
            buttonLabel: _busyCard ? 'بعمل الكارت…' : 'اعمل كارت العميل',
            onPressed: _busyCard ? null : _makeCard,
            qrData: _cardLink?.qrData ?? '',
            linkText: _cardLink?.url ?? '',
          ),
          const Divider(height: 28, color: ColorManager.border),
          _channelBlock(
            type: CompanyFlowNodeType.telegram,
            title: 'Telegram',
            state: telegramState,
            buttonLabel: _busyTelegram ? 'بجيب الكود…' : 'هات كود ربط Telegram',
            onPressed: _busyTelegram ? null : _makeTelegram,
            qrData: _telegramLink?.qrData ?? '',
            linkText: _telegramLink?.deepLink ?? '',
            extraText: (_telegramLink?.code.isNotEmpty ?? false)
                ? 'كود الربط: ${_telegramLink!.code}'
                : '',
          ),
          if (_note.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Text(
              _note,
              style: const TextStyle(
                height: 1.6,
                fontWeight: FontWeight.w700,
                color: ColorManager.darkPrimary,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _channelBlock({
    required String type,
    required String title,
    required String state,
    required String buttonLabel,
    required VoidCallback? onPressed,
    required String qrData,
    required String linkText,
    String extraText = '',
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            CompanyFlowServiceIcon(type: type, size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    state,
                    style: const TextStyle(
                      color: ColorManager.textSecondary,
                      height: 1.5,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: onPressed,
          icon: const Icon(Icons.qr_code_2_outlined),
          label: Text(buttonLabel),
          style: OutlinedButton.styleFrom(
            foregroundColor: ColorManager.darkPrimary,
            side: const BorderSide(color: ColorManager.borderDark),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        if (qrData.isNotEmpty) ...<Widget>[
          const SizedBox(height: 14),
          Center(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ColorManager.border),
              ),
              child: QrImageView(
                data: qrData,
                size: 190,
                backgroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '${widget.contactName} يصور الكود ده بموبايله',
              style: const TextStyle(
                color: ColorManager.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
        if (extraText.isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          SelectableText(
            extraText,
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ],
        if (linkText.isNotEmpty) ...<Widget>[
          const SizedBox(height: 10),
          SelectableText(
            linkText,
            style: const TextStyle(
              color: ColorManager.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _copy(linkText, 'الرابط'),
                  icon: const Icon(Icons.copy_outlined, size: 18),
                  label: const Text('نسخ الرابط'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _share(linkText),
                  style: FilledButton.styleFrom(
                    backgroundColor: ColorManager.brandGreen,
                  ),
                  icon: const Icon(Icons.share_outlined, size: 18),
                  label: const Text('مشاركة'),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
