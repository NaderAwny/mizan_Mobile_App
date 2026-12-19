import 'package:flutter/material.dart';
import 'package:mizan/presentation/resources/color_manager.dart';

import 'company_flow_icons.dart';
import 'company_flow_models.dart';
import 'company_flow_service.dart';
import 'company_models.dart';

/// لوحات شركة ميزان: نشاط، موافقات، اقتراحات المدرب، حالة القنوات،
/// وصندوق التحويلات اليدوي. كل لوحة تجيب بياناتها من السيرفر وتقول
/// بصراحة لو ما قدرتش — مفيش أرقام متخيلة.

Future<void> showCompanySheet(BuildContext context, Widget child) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: ColorManager.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (BuildContext context) => Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 18,
            right: 18,
            top: 14,
            bottom: 22 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: child,
        ),
      ),
    ),
  );
}

Widget sheetHeader(String title, String subtitle) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      Center(
        child: Container(
          width: 44,
          height: 5,
          decoration: BoxDecoration(
            color: ColorManager.borderDark,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
      ),
      const SizedBox(height: 14),
      Text(
        title,
        style: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w900,
          color: ColorManager.textPrimary,
        ),
      ),
      if (subtitle.isNotEmpty) ...<Widget>[
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: const TextStyle(color: ColorManager.textSecondary, height: 1.5),
        ),
      ],
      const SizedBox(height: 14),
    ],
  );
}

Widget honestError(String what, VoidCallback onRetry) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: <Widget>[
      Text(
        'ما قدرتش أجيب $what من السيرفر دلوقتي. '
        'ده مش معناه إن مفيش حاجة — معناه إن الاتصال أو السيرفر ما ردش.',
        style: const TextStyle(height: 1.6, color: ColorManager.textPrimary),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        onPressed: onRetry,
        icon: const Icon(Icons.refresh),
        label: const Text('حاول تاني'),
      ),
    ],
  );
}

Widget loadingRow(String text) {
  return Row(
    children: <Widget>[
      const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2.4,
          color: ColorManager.primary,
        ),
      ),
      const SizedBox(width: 10),
      Text(text, style: const TextStyle(color: ColorManager.textSecondary)),
    ],
  );
}

String moneyText(double? amount) {
  if (amount == null) return 'غير مؤكد';
  final String fixed = amount == amount.roundToDouble()
      ? amount.toStringAsFixed(0)
      : amount.toStringAsFixed(2);
  return '$fixed ج.م';
}

// ── النشاط ─────────────────────────────────────────────────────────────────
class CompanyActivitySheet extends StatefulWidget {
  final CompanyFlowService service;
  const CompanyActivitySheet({super.key, required this.service});

  @override
  State<CompanyActivitySheet> createState() => _CompanyActivitySheetState();
}

class _CompanyActivitySheetState extends State<CompanyActivitySheet> {
  List<CompanyActivityItem>? _items;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final List<CompanyActivityItem> items = await widget.service.activity();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        sheetHeader('نشاط الشركة', 'آخر حاجة عملتها شركتك، من السيرفر مباشرة.'),
        if (_failed)
          honestError('نشاط الشركة', _load)
        else if (_items == null)
          loadingRow('بجيب النشاط…')
        else if (_items!.isEmpty)
          const Text(
            'لسه مفيش نشاط متسجل. شغّل الشركة وجرّب الفلو الأول.',
            style: TextStyle(height: 1.6),
          )
        else
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 380),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: _items!.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, color: ColorManager.border),
              itemBuilder: (BuildContext context, int i) {
                final CompanyActivityItem a = _items![i];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(
                    Icons.bolt_outlined,
                    color: ColorManager.darkPrimary,
                  ),
                  title: Text(
                    a.title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    <String>[
                      if (a.detail.isNotEmpty) a.detail,
                      if (a.timeText.isNotEmpty) a.timeText,
                    ].join(' • '),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

// ── الموافقات ──────────────────────────────────────────────────────────────
class CompanyApprovalsSheet extends StatefulWidget {
  final CompanyFlowService service;
  const CompanyApprovalsSheet({super.key, required this.service});

  @override
  State<CompanyApprovalsSheet> createState() => _CompanyApprovalsSheetState();
}

class _CompanyApprovalsSheetState extends State<CompanyApprovalsSheet> {
  List<CompanyApproval>? _items;
  bool _failed = false;
  String? _busyId;
  String _note = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final List<CompanyApproval> items = await widget.service.approvals();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _act(CompanyApproval a, bool approve) async {
    setState(() {
      _busyId = a.id;
      _note = '';
    });
    try {
      if (approve) {
        await widget.service.approve(a.id);
      } else {
        await widget.service.reject(a.id);
      }
      if (!mounted) return;
      setState(() {
        _items?.removeWhere((CompanyApproval x) => x.id == a.id);
        _note = approve
            ? 'اتأكدت الموافقة واتسجلت بموافقتك.'
            : 'اترفضت، ومفيش حاجة اتسجلت.';
      });
    } catch (_) {
      if (mounted) {
        setState(() => _note = 'ما تمش من السيرفر، جرّب تاني. مفيش حاجة اتغيرت.');
      }
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<CompanyApproval> pending = (_items ?? <CompanyApproval>[])
        .where((CompanyApproval a) => a.isPending)
        .toList();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        sheetHeader(
          'موافقات مستنياك',
          'مفيش فلوس بتتسجل ولا رسالة مهمة بتتبعت من غير موافقتك هنا.',
        ),
        if (_note.isNotEmpty) ...<Widget>[
          Text(
            _note,
            style: const TextStyle(
              color: ColorManager.brandGreen,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (_failed)
          honestError('الموافقات', _load)
        else if (_items == null)
          loadingRow('بجيب الموافقات…')
        else if (pending.isEmpty)
          const Text(
            'مفيش موافقات مستنية دلوقتي.',
            style: TextStyle(height: 1.6, fontWeight: FontWeight.w700),
          )
        else
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: pending.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int i) {
                final CompanyApproval a = pending[i];
                final bool busy = _busyId == a.id;
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ColorManager.background,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              a.title.isEmpty ? 'طلب موافقة' : a.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          if (a.amount != null)
                            Text(
                              moneyText(a.amount),
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                                color: ColorManager.brandGreen,
                              ),
                            ),
                        ],
                      ),
                      if (a.detail.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 4),
                        Text(
                          a.detail,
                          style: const TextStyle(
                            color: ColorManager.textSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: FilledButton(
                              onPressed: busy ? null : () => _act(a, true),
                              style: FilledButton.styleFrom(
                                backgroundColor: ColorManager.brandGreen,
                              ),
                              child: Text(busy ? 'لحظة…' : 'أيوه، أكّد'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: busy ? null : () => _act(a, false),
                              child: const Text('لا، ارفض'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

// ── اقتراحات المدرب ────────────────────────────────────────────────────────
class CompanySuggestionsSheet extends StatefulWidget {
  final CompanyFlowService service;

  /// يطبق فلوًا رجع من السيرفر بعد القبول، أو يضيف خطوة من نوع معين.
  final void Function(CompanyFlowDefinition flow) onApplyFlow;
  final void Function(String nodeType) onAddNodeType;

  const CompanySuggestionsSheet({
    super.key,
    required this.service,
    required this.onApplyFlow,
    required this.onAddNodeType,
  });

  @override
  State<CompanySuggestionsSheet> createState() =>
      _CompanySuggestionsSheetState();
}

class _CompanySuggestionsSheetState extends State<CompanySuggestionsSheet> {
  List<CompanySuggestion>? _items;
  bool _failed = false;
  String? _busyId;
  String _note = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    try {
      final List<CompanySuggestion> items =
          await widget.service.suggestions();
      if (mounted) setState(() => _items = items);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _accept(CompanySuggestion s) async {
    setState(() {
      _busyId = s.id;
      _note = '';
    });
    try {
      final CompanyFlowDefinition? flow =
          await widget.service.acceptSuggestion(s.id);
      if (!mounted) return;
      if (flow != null && flow.nodes.isNotEmpty) {
        widget.onApplyFlow(flow);
        setState(() => _note = 'اتقبل الاقتراح واتطبق على الفلو قدامك.');
      } else if (CompanyFlowNodeType.all.contains(s.nodeType)) {
        widget.onAddNodeType(s.nodeType);
        setState(
          () => _note =
              'اتقبل الاقتراح وضفت خطوة «${CompanyFlowNodeType.titleOf(s.nodeType)}» على اللوحة.',
        );
      } else {
        setState(
          () => _note =
              'اتقبل الاقتراح على السيرفر، بس ما رجعش خطوة أقدر أرسمها. '
              'راجع الفلو بعد الحفظ.',
        );
      }
      setState(
        () => _items?.removeWhere((CompanySuggestion x) => x.id == s.id),
      );
    } catch (_) {
      if (mounted) {
        setState(() => _note = 'القبول ما تمش من السيرفر، والفلو ما اتغيرش.');
      }
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  Future<void> _dismiss(CompanySuggestion s) async {
    setState(() => _busyId = s.id);
    try {
      await widget.service.dismissSuggestion(s.id);
      if (mounted) {
        setState(() {
          _items?.removeWhere((CompanySuggestion x) => x.id == s.id);
          _note = 'اترفض الاقتراح، والفلو زي ما هو.';
        });
      }
    } catch (_) {
      if (mounted) setState(() => _note = 'الرفض ما تمش من السيرفر، جرّب تاني.');
    } finally {
      if (mounted) setState(() => _busyId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        sheetHeader(
          'المدرب بيقترح',
          'اقتراحات من أرقام محلك. قبولك يضيف خطوة للفلو قدامك، ورفضك ما يغيرش حاجة.',
        ),
        if (_note.isNotEmpty) ...<Widget>[
          Text(
            _note,
            style: const TextStyle(
              color: ColorManager.brandGreen,
              fontWeight: FontWeight.w700,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
        ],
        if (_failed)
          honestError('اقتراحات المدرب', _load)
        else if (_items == null)
          loadingRow('بجيب الاقتراحات…')
        else if (_items!.isEmpty)
          const Text(
            'مفيش اقتراحات جديدة دلوقتي.',
            style: TextStyle(height: 1.6, fontWeight: FontWeight.w700),
          )
        else
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 400),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: _items!.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (BuildContext context, int i) {
                final CompanySuggestion s = _items![i];
                final bool busy = _busyId == s.id;
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: ColorManager.background,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          if (CompanyFlowNodeType.all.contains(s.nodeType)) ...<Widget>[
                            CompanyFlowServiceIcon(type: s.nodeType, size: 34),
                            const SizedBox(width: 10),
                          ],
                          Expanded(
                            child: Text(
                              s.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (s.detail.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 6),
                        Text(
                          s.detail,
                          style: const TextStyle(
                            color: ColorManager.textSecondary,
                            height: 1.5,
                          ),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: FilledButton(
                              onPressed: busy ? null : () => _accept(s),
                              style: FilledButton.styleFrom(
                                backgroundColor: ColorManager.primary,
                              ),
                              child: Text(busy ? 'لحظة…' : 'اقبل وضيفها'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: busy ? null : () => _dismiss(s),
                              child: const Text('مش دلوقتي'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

// ── حالة القنوات ───────────────────────────────────────────────────────────
class CompanyChannelsSheet extends StatefulWidget {
  final CompanyFlowService service;
  const CompanyChannelsSheet({super.key, required this.service});

  @override
  State<CompanyChannelsSheet> createState() => _CompanyChannelsSheetState();
}

class _CompanyChannelsSheetState extends State<CompanyChannelsSheet> {
  CompanyDashboard? _dashboard;
  TelegramStatus? _telegram;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    CompanyDashboard? dashboard;
    TelegramStatus? telegram;
    try {
      dashboard = await widget.service.dashboard();
    } catch (_) {}
    try {
      telegram = await widget.service.telegramStatus();
    } catch (_) {}
    if (mounted) {
      setState(() {
        _dashboard = dashboard;
        _telegram = telegram;
        _loading = false;
      });
    }
  }

  String _channelState(List<String> keys, String fallback) {
    final Map<String, bool?> channels =
        _dashboard?.channels ?? const <String, bool?>{};
    for (final String k in keys) {
      if (channels.containsKey(k)) {
        return channels[k] == true ? 'مفعّلة حسب السيرفر' : 'غير مفعّلة حسب السيرفر';
      }
    }
    return fallback;
  }

  Widget _row(String type, String name, String state) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: <Widget>[
          CompanyFlowServiceIcon(type: type, size: 38),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(name, style: const TextStyle(fontWeight: FontWeight.w800)),
                Text(
                  state,
                  style: const TextStyle(
                    color: ColorManager.textSecondary,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TelegramStatus? tg = _telegram;
    final String telegramState = tg == null
        ? 'ما قدرتش أتأكد من السيرفر — اعتبرها غير مفعّلة لحد ما تتأكد.'
        : tg.isActive
            ? 'مفعّلة ومربوطة حسب السيرفر.'
            : tg.botConfigured == true
                ? 'البوت مجهز بس الربط لسه ما تمش (لازم Start مرة واحدة).'
                : 'غير مفعّلة لسه على السيرفر.';
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        sheetHeader(
          'حالة القنوات',
          'بصراحة: اللي مش مؤكد من السيرفر مكتوب إنه غير مؤكد، مش هنمثل إنه شغال.',
        ),
        if (_loading)
          loadingRow('بتأكد من القنوات…')
        else ...<Widget>[
          _row(
            CompanyFlowNodeType.customerCard,
            'كارت العميل (Firebase)',
            _channelState(
              <String>['customerCard', 'customer_card', 'firebase', 'push'],
              'بيتفعّل لكل عميل لوحده لما يصور QR من صفحة العميل ويوافق على الإشعارات.',
            ),
          ),
          const Divider(height: 1, color: ColorManager.border),
          _row(CompanyFlowNodeType.telegram, 'Telegram', telegramState),
          const Divider(height: 1, color: ColorManager.border),
          _row(
            CompanyFlowNodeType.gmailNotify,
            'إيميل Gmail',
            _channelState(
              <String>['gmail', 'email'],
              'حالتها من السيرفر غير مؤكدة هنا؛ الإيميل الأصلي في ميزان شغال زي ما هو.',
            ),
          ),
          const Divider(height: 1, color: ColorManager.border),
          _row(
            CompanyFlowNodeType.geminiReply,
            'Gemini يفهم الرد',
            _channelState(
              <String>['gemini', 'ai'],
              'بيبان في شات الفلو إذا الرد جاي من Gemini ولا رد محلي.',
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'واتساب الرسمي وSMS هييجوا بعد أول دخل، مش دلوقتي.',
            style: TextStyle(color: ColorManager.textSecondary),
          ),
        ],
      ],
    );
  }
}

// ── صندوق التحويلات اليدوي ─────────────────────────────────────────────────
class CompanyTransferSheet extends StatefulWidget {
  final CompanyFlowService service;
  const CompanyTransferSheet({super.key, required this.service});

  @override
  State<CompanyTransferSheet> createState() => _CompanyTransferSheetState();
}

class _CompanyTransferSheetState extends State<CompanyTransferSheet> {
  final TextEditingController _amount = TextEditingController();
  final TextEditingController _sender = TextEditingController();
  final TextEditingController _reference = TextEditingController();
  String _channel = 'instapay';
  bool _sending = false;
  String _note = '';
  bool _done = false;

  @override
  void dispose() {
    _amount.dispose();
    _sender.dispose();
    _reference.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final double? amount = double.tryParse(_amount.text.trim().replaceAll(',', ''));
    if (amount == null || amount <= 0) {
      setState(() => _note = 'اكتب مبلغ صح أكبر من صفر.');
      return;
    }
    if (_sender.text.trim().isEmpty) {
      setState(() => _note = 'اكتب اسم اللي حوّل.');
      return;
    }
    setState(() {
      _sending = true;
      _note = '';
    });
    try {
      await widget.service.submitTransfer(
        amount: amount,
        senderName: _sender.text.trim(),
        channel: _channel,
        reference: _reference.text.trim(),
      );
      if (mounted) {
        setState(() {
          _done = true;
          _note =
              'اتسجلت التحويلة كموافقة مستنية تأكيدك في «موافقات». '
              'مفيش فلوس اتسجلت في حساباتك لحد ما تأكد بنفسك.';
        });
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => _note = 'ما اتسجلتش على السيرفر، جرّب تاني وانت متصل.',
        );
      }
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  InputDecoration _decoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: ColorManager.background,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: ColorManager.borderDark),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          sheetHeader(
            'صندوق التحويلات',
            'إدخال يدوي بس: ميزان مش بيقرأ حساب InstaPay أو Vodafone Cash '
            'تلقائيًا. انت تكتب التحويلة، وهي تظهر لك كموافقة تأكدها بنفسك.',
          ),
          SegmentedButton<String>(
            segments: const <ButtonSegment<String>>[
              ButtonSegment<String>(value: 'instapay', label: Text('InstaPay')),
              ButtonSegment<String>(
                value: 'vodafone_cash',
                label: Text('Vodafone Cash'),
              ),
            ],
            selected: <String>{_channel},
            onSelectionChanged: (Set<String> v) =>
                setState(() => _channel = v.first),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: _decoration('المبلغ (ج.م)', 'مثال: 500'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _sender,
            decoration: _decoration('اسم اللي حوّل', 'اسم العميل'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _reference,
            decoration: _decoration('مرجع التحويلة (اختياري)', 'رقم العملية لو موجود'),
          ),
          if (_note.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Text(
              _note,
              style: TextStyle(
                height: 1.6,
                fontWeight: FontWeight.w700,
                color: _done ? ColorManager.brandGreen : ColorManager.error,
              ),
            ),
          ],
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _sending || _done ? null : _submit,
              style: FilledButton.styleFrom(
                backgroundColor: ColorManager.primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                _done ? 'اتسجلت للموافقة ✓' : (_sending ? 'بسجل…' : 'سجّلها للموافقة'),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
