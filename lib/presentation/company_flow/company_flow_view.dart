import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/presentation/resources/color_manager.dart';

import 'company_flow_icons.dart';
import 'company_flow_models.dart';
import 'company_flow_service.dart';
import 'company_models.dart';
import 'company_panels.dart';

/// شاشة بناء فلو الشركة.
/// اللوحة فوق (سحب وربط أيقونات حقيقية)، والشات تحتها داخل هذه الشاشة فقط
/// وكتابة فقط. الشات يروح للسيرفر الأول (Gemini) ويطبق الفلو الراجع مرئيًا؛
/// لو السيرفر ما ردش فيه رد محلي موسوم بوضوح إنه محلي.
class CompanyFlowView extends StatefulWidget {
  const CompanyFlowView({super.key});

  @override
  State<CompanyFlowView> createState() => _CompanyFlowViewState();
}

class _ChatMessage {
  final bool fromOwner;
  final String text;

  /// مصدر الرد: 'Gemini' أو 'رد محلي' — يظهر فوق الرسالة بصراحة.
  final String source;
  const _ChatMessage(this.fromOwner, this.text, [this.source = '']);
}

class _CompanyFlowViewState extends State<CompanyFlowView> {
  static const double _canvasWidth = 900;
  static const double _canvasHeight = 540;
  static const double _nodeWidth = 118;
  static const double _nodeHeight = 118;

  late final CompanyFlowService _service;
  CompanyFlowDefinition _flow = CompanyFlowDefinition.collectTemplate();
  final List<CompanyFlowDefinition> _undoStack = <CompanyFlowDefinition>[];
  final List<_ChatMessage> _messages = <_ChatMessage>[
    const _ChatMessage(
      false,
      'أهلًا بيك في شركتك. اسحب أيقونة من الشريط وحطها على اللوحة، '
      'أو اكتب لي هنا «كمّل على الفلو» وأنا أضيف الخطوة قدامك. '
      'ولما تخلص اكتب «اشرح الفلو» أو دوس «جرّب الفلو».',
    ),
  ];
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _chatScroll = ScrollController();
  final TransformationController _transform = TransformationController();

  String? _selectedNodeId;
  String? _connectFromId;
  bool _panEnabled = true;
  bool _loading = true;
  bool _saving = false;
  bool _dryRunning = false;
  bool _chatSending = false;
  bool _companyBusy = false;
  List<CompanyTemplate> _serverTemplates = <CompanyTemplate>[];
  String _status = '';
  int _nodeCounter = 100;

  @override
  void initState() {
    super.initState();
    _service = CompanyFlowService(getIt<Dio>());
    _load();
  }

  @override
  void dispose() {
    _chatController.dispose();
    _chatScroll.dispose();
    _transform.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final CompanyFlowDefinition? remote = await _service.fetchFlow();
      if (!mounted) return;
      if (remote != null) {
        setState(() {
          _flow = remote;
          _status = 'جبت الفلو المحفوظ بتاعك.';
        });
      } else {
        final CompanyFlowDefinition? local = await _service.loadLocal();
        if (!mounted) return;
        setState(() {
          if (local != null) _flow = local;
          _status = local != null
              ? 'جبت آخر نسخة محفوظة على الجهاز.'
              : 'ده قالب «حصّل فلوسي» الجاهز، عدّل عليه براحتك.';
        });
      }
    } catch (_) {
      final CompanyFlowDefinition? local = await _service.loadLocal();
      if (!mounted) return;
      setState(() {
        if (local != null) _flow = local;
        _status =
            'ما قدرتش أوصل للسيرفر دلوقتي، شغال على النسخة المحلية/القالب. '
            'الحفظ على السيرفر هيتأكد لما تدوس حفظ.';
      });
    } finally {
      if (mounted) setState(() => _loading = false);
    }
    try {
      final List<CompanyTemplate> templates = await _service.templates();
      if (mounted && templates.isNotEmpty) {
        setState(() => _serverTemplates = templates);
      }
    } catch (_) {
      // القوالب المحلية الجاهزة موجودة دائمًا كبديل.
    }
  }

  void _applyFlow(CompanyFlowDefinition flow, String status) {
    _pushUndo();
    setState(() {
      _flow = flow;
      _selectedNodeId = null;
      _connectFromId = null;
      _status = status;
    });
  }

  Future<void> _toggleCompany(bool value) async {
    if (_companyBusy) return;
    setState(() => _companyBusy = true);
    try {
      if (value) {
        await _service.start();
      } else {
        await _service.stopAll();
      }
      if (!mounted) return;
      _pushUndo();
      setState(() {
        _flow.enabled = value;
        _status = value
            ? 'الشركة اشتغلت على السيرفر. احفظ الفلو لو عدّلت فيه.'
            : 'الشركة وقفت فورًا على السيرفر (إيقاف الكل).';
      });
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _status =
            'ما قدرتش ${value ? 'أشغّل' : 'أوقف'} الشركة على السيرفر، '
            'فالحالة ما اتغيرتش. جرّب تاني وانت متصل.',
      );
    } finally {
      if (mounted) setState(() => _companyBusy = false);
    }
  }

  void _pushUndo() {
    _undoStack.add(_flow.deepCopy());
    if (_undoStack.length > 30) _undoStack.removeAt(0);
  }

  void _undo() {
    if (_undoStack.isEmpty) return;
    setState(() {
      _flow = _undoStack.removeLast();
      _selectedNodeId = null;
      _connectFromId = null;
      _status = 'رجعت خطوة.';
    });
  }

  CompanyFlowNode? _nodeById(String id) {
    for (final CompanyFlowNode node in _flow.nodes) {
      if (node.id == id) return node;
    }
    return null;
  }

  void _addNode(String type, Offset position, {bool connectToLast = true}) {
    _pushUndo();
    final String id = 'n${_nodeCounter++}';
    final CompanyFlowNode node = CompanyFlowNode(
      id: id,
      type: type,
      x: position.dx.clamp(0, _canvasWidth - _nodeWidth),
      y: position.dy.clamp(0, _canvasHeight - _nodeHeight),
    );
    final String? lastId = _flow.nodes.isEmpty ? null : _flow.nodes.last.id;
    setState(() {
      _flow.nodes.add(node);
      if (connectToLast && lastId != null && lastId != id) {
        _flow.edges.add(CompanyFlowEdge(fromId: lastId, toId: id));
      }
      _selectedNodeId = id;
    });
  }

  void _deleteSelected() {
    final String? id = _selectedNodeId;
    if (id == null) return;
    _pushUndo();
    setState(() {
      _flow.nodes.removeWhere((CompanyFlowNode n) => n.id == id);
      _flow.edges.removeWhere(
        (CompanyFlowEdge e) => e.fromId == id || e.toId == id,
      );
      _selectedNodeId = null;
      _connectFromId = null;
      _status = 'شلت الخطوة.';
    });
  }

  void _onNodeTap(CompanyFlowNode node) {
    if (_connectFromId != null && _connectFromId != node.id) {
      final String from = _connectFromId!;
      final bool exists = _flow.edges.any(
        (CompanyFlowEdge e) => e.fromId == from && e.toId == node.id,
      );
      if (!exists) {
        _pushUndo();
        setState(() {
          _flow.edges.add(CompanyFlowEdge(fromId: from, toId: node.id));
          _status =
              'وصلت «${CompanyFlowNodeType.titleOf(_nodeById(from)?.type ?? '')}» '
              'بـ«${CompanyFlowNodeType.titleOf(node.type)}».';
        });
      }
      setState(() {
        _connectFromId = null;
        _selectedNodeId = node.id;
      });
      return;
    }
    setState(() => _selectedNodeId = node.id);
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
      _status = 'بحفظ…';
    });
    try {
      await _service.saveFlow(_flow);
      if (!mounted) return;
      setState(() => _status = 'اتحفظ الفلو على السيرفر وعلى الجهاز.');
    } catch (_) {
      if (!mounted) return;
      setState(
        () => _status =
            'الحفظ على السيرفر ما تمش، لكن النسخة محفوظة على الجهاز. '
            'جرّب تاني وانت متصل.',
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _dryRun() async {
    setState(() => _dryRunning = true);
    try {
      final CompanyFlowDryRunResult result = await _service.dryRun(_flow);
      if (!mounted) return;
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: ColorManager.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        builder: (BuildContext context) => _DryRunSheet(result: result),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'التجربة الجافة ما اشتغلتش دلوقتي، وما اتبعتش أي حاجة. '
            'اتأكد من الاتصال وجرّب تاني.',
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _dryRunning = false);
    }
  }

  String _explainFlow() {
    if (_flow.nodes.isEmpty) {
      return 'الفلو فاضي دلوقتي. اسحب أيقونة «قسط اتأخر» الأول، '
          'أو اكتب لي «كمّل على الفلو».';
    }
    final Map<String, String> next = <String, String>{};
    final Set<String> hasIncoming = <String>{};
    for (final CompanyFlowEdge edge in _flow.edges) {
      next[edge.fromId] = edge.toId;
      hasIncoming.add(edge.toId);
    }
    CompanyFlowNode start = _flow.nodes.first;
    for (final CompanyFlowNode node in _flow.nodes) {
      if (!hasIncoming.contains(node.id)) {
        start = node;
        break;
      }
    }
    final List<String> steps = <String>[];
    final Set<String> seen = <String>{};
    CompanyFlowNode? current = start;
    while (current != null && !seen.contains(current.id)) {
      seen.add(current.id);
      steps.add(
        '${steps.length + 1}. ${CompanyFlowNodeType.titleOf(current.type)}'
        ' (${CompanyFlowNodeType.descriptionOf(current.type)})',
      );
      final String? nextId = next[current.id];
      current = nextId == null ? null : _nodeById(nextId);
    }
    for (final CompanyFlowNode node in _flow.nodes) {
      if (!seen.contains(node.id)) {
        steps.add(
          '• ${CompanyFlowNodeType.titleOf(node.type)} — لسه مش موصولة بحاجة.',
        );
      }
    }
    return 'الفلو «${_flow.name}» هيمشي كده:\n${steps.join('\n')}\n'
        'ومفيش فلوس هتتسجل من غير موافقتك، ومفيش رسالة هتتبعت '
        'لعميل بياناته ناقصة.';
  }

  Future<void> _sendChat() async {
    final String text = _chatController.text.trim();
    if (text.isEmpty || _chatSending) return;
    _chatController.clear();
    setState(() {
      _messages.add(_ChatMessage(true, text));
      _chatSending = true;
    });
    _scrollChatToBottom();

    // السيرفر الأول: يرجع فلوًا معدلًا نطبقه مرئيًا على اللوحة.
    try {
      final CompanyChatResult result = await _service.chat(text, _flow);
      if (!mounted) return;
      final String reply = result.reply.isNotEmpty
          ? result.reply
          : 'تمام، عدّلت الفلو قدامك.';
      final String full = result.explanation.isNotEmpty
          ? '$reply\n\n${result.explanation}'
          : reply;
      if (result.flow != null) {
        _pushUndo();
        setState(() {
          _flow = result.flow!;
          _selectedNodeId = null;
          _connectFromId = null;
        });
      }
      setState(() {
        _messages.add(
          _ChatMessage(false, full, result.usedGemini ? 'Gemini' : 'السيرفر'),
        );
        _chatSending = false;
      });
      _scrollChatToBottom();
      return;
    } catch (_) {
      // سقوط صادق للرد المحلي، موسوم إنه محلي.
      if (!mounted) return;
      final String reply = _localChatReply(text);
      setState(() {
        _messages.add(_ChatMessage(false, reply, 'رد محلي — السيرفر ما ردش'));
        _chatSending = false;
      });
      _scrollChatToBottom();
    }
  }

  void _scrollChatToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScroll.hasClients) {
        _chatScroll.animateTo(
          _chatScroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _localChatReply(String text) {
    final String normalized = text
        .replaceAll('إ', 'ا')
        .replaceAll('أ', 'ا')
        .replaceAll('ة', 'ه')
        .toLowerCase();

    String reply;
    if (normalized.contains('اشرح') ||
        normalized.contains('هيمشي') ||
        normalized.contains('ازاي')) {
      reply = _explainFlow();
    } else if (normalized.contains('احذف') ||
        normalized.contains('شيل') ||
        normalized.contains('امسح')) {
      if (_selectedNodeId != null) {
        final String title = CompanyFlowNodeType.titleOf(
          _nodeById(_selectedNodeId!)?.type ?? '',
        );
        _deleteSelected();
        reply = 'شلت خطوة «$title» من الفلو قدامك.';
      } else {
        reply = 'دوس على الخطوة اللي عاوز تشيلها الأول، وبعدين قولي «شيلها».';
      }
    } else {
      final String? type = _detectNodeType(normalized);
      if (type != null) {
        final bool exists = _flow.nodes.any(
          (CompanyFlowNode n) => n.type == type,
        );
        if (exists &&
            !normalized.contains('تاني') &&
            !normalized.contains('كمان')) {
          reply =
              'خطوة «${CompanyFlowNodeType.titleOf(type)}» موجودة أصلًا في الفلو. '
              'لو عاوز واحدة تانية قولي «ضيف واحدة كمان».';
        } else {
          final Offset position = _nextFreePosition();
          _addNode(type, position);
          reply =
              'حطيت خطوة «${CompanyFlowNodeType.titleOf(type)}» على اللوحة '
              'ووصلتها بآخر خطوة. تقدر تسحبها لمكانها اللي يعجبك.\n'
              '${_explainFlow()}';
        }
      } else if (normalized.contains('كمل') ||
          normalized.contains('ضيف') ||
          normalized.contains('ابعت')) {
        final String? missing = _firstMissingType();
        if (missing == null) {
          reply =
              'الفلو كامل بالخطوات الأساسية. دوس «جرّب الفلو» تشوف '
              'مين كان هيتبعت له من غير ما يتبعت حاجة فعلًا.';
        } else {
          _addNode(missing, _nextFreePosition());
          reply =
              'كمّلت على الفلو وحطيت «${CompanyFlowNodeType.titleOf(missing)}» '
              'ووصلتها قدامك.\n${_explainFlow()}';
        }
      } else {
        reply =
            'أقدر أساعدك في الفلو ده: قولي «ضيف كارت عميل» أو «ضيف تيليجرام» '
            'أو «كمّل على الفلو» أو «اشرح الفلو»، وأنا أعدّل قدامك على اللوحة.';
      }
    }

    return reply;
  }

  String? _detectNodeType(String normalized) {
    if (normalized.contains('كارت')) {
      return CompanyFlowNodeType.customerCard;
    }
    if (normalized.contains('تيليجرام') || normalized.contains('telegram')) {
      return CompanyFlowNodeType.telegram;
    }
    if (normalized.contains('جيميني') ||
        normalized.contains('gemini') ||
        normalized.contains('يفهم') ||
        normalized.contains('الرد')) {
      return CompanyFlowNodeType.geminiReply;
    }
    if (normalized.contains('موافق') || normalized.contains('اسالني')) {
      return CompanyFlowNodeType.ownerApproval;
    }
    if (normalized.contains('استنى') ||
        normalized.contains('انتظر') ||
        normalized.contains('تابع')) {
      return CompanyFlowNodeType.waitFollowup;
    }
    if (normalized.contains('ايميل') || normalized.contains('gmail')) {
      return CompanyFlowNodeType.gmailNotify;
    }
    if (normalized.contains('قبل الميعاد') || normalized.contains('قرب')) {
      return CompanyFlowNodeType.triggerUpcoming;
    }
    if (normalized.contains('اختف') || normalized.contains('رجع')) {
      return CompanyFlowNodeType.triggerInactive;
    }
    if (normalized.contains('اسبوع') || normalized.contains('لخص')) {
      return CompanyFlowNodeType.weeklySummary;
    }
    if (normalized.contains('اتاخر') || normalized.contains('قسط')) {
      return CompanyFlowNodeType.triggerOverdue;
    }
    return null;
  }

  String? _firstMissingType() {
    const List<String> order = <String>[
      CompanyFlowNodeType.triggerOverdue,
      CompanyFlowNodeType.customerCard,
      CompanyFlowNodeType.telegram,
      CompanyFlowNodeType.geminiReply,
      CompanyFlowNodeType.ownerApproval,
      CompanyFlowNodeType.waitFollowup,
    ];
    for (final String type in order) {
      if (!_flow.nodes.any((CompanyFlowNode n) => n.type == type)) {
        return type;
      }
    }
    return null;
  }

  Offset _nextFreePosition() {
    final int index = _flow.nodes.length;
    final double x = 700 - (index % 4) * 190;
    final double y = 60 + (index ~/ 4) * 150;
    return Offset(
      x.clamp(20, _canvasWidth - _nodeWidth - 20),
      y.clamp(20, _canvasHeight - _nodeHeight - 20),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ColorManager.background,
        appBar: AppBar(
          backgroundColor: ColorManager.surface,
          foregroundColor: ColorManager.textPrimary,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.canPop()
                ? context.pop()
                : context.go(Routes.homeRoute),
          ),
          title: Row(
            children: <Widget>[
              Text(
                _flow.name,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: ColorManager.surfaceMuted,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: const Text(
                  'شركة ميزان',
                  style: TextStyle(
                    fontSize: 12,
                    color: ColorManager.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          actions: <Widget>[
            Row(
              children: <Widget>[
                Text(
                  _flow.enabled ? 'شغالة' : 'واقفة',
                  style: const TextStyle(
                    fontSize: 13,
                    color: ColorManager.textSecondary,
                  ),
                ),
                Switch(
                  value: _flow.enabled,
                  activeThumbColor: ColorManager.brandGreen,
                  onChanged: _companyBusy ? null : _toggleCompany,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: FilledButton(
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                ),
                child: Text(_saving ? 'بحفظ…' : 'حفظ'),
              ),
            ),
          ],
        ),
        body: _loading
            ? const Center(
                child: CircularProgressIndicator(
                  color: ColorManager.primary,
                ),
              )
            : Column(
                children: <Widget>[
                  if (_status.isNotEmpty)
                    Container(
                      width: double.infinity,
                      color: ColorManager.lightPrimary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      child: Text(
                        _status,
                        style: const TextStyle(
                          fontSize: 13,
                          color: ColorManager.darkPrimary,
                        ),
                      ),
                    ),
                  _buildTemplates(),
                  _buildPalette(),
                  Expanded(flex: 5, child: _buildCanvas()),
                  _buildToolbar(),
                  _buildPanelsRow(),
                  Expanded(flex: 4, child: _buildChat()),
                ],
              ),
      ),
    );
  }


  Widget _buildTemplates() {
    final List<(String, CompanyFlowDefinition)> local =
        <(String, CompanyFlowDefinition)>[
      ('حصّل فلوسي', CompanyFlowDefinition.collectTemplate()),
      ('فكّر قبل الميعاد', CompanyFlowDefinition.remindBeforeTemplate()),
      ('رجّع اللي اختفوا', CompanyFlowDefinition.reviveTemplate()),
      ('لخّص أسبوعي', CompanyFlowDefinition.weeklySummaryTemplate()),
      ('من الصفر', CompanyFlowDefinition.blank()),
    ];
    return Container(
      color: ColorManager.background,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            const Text(
              'قوالب جاهزة:',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: ColorManager.textSecondary,
              ),
            ),
            const SizedBox(width: 8),
            for (final (String label, CompanyFlowDefinition flow) in local)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ActionChip(
                  label: Text(label),
                  backgroundColor: ColorManager.surface,
                  side: const BorderSide(color: ColorManager.borderDark),
                  onPressed: () => _applyFlow(
                    flow.deepCopy(),
                    'حطيت قالب «$label» على اللوحة. عدّل واحفظ وجرّب قبل التشغيل.',
                  ),
                ),
              ),
            for (final CompanyTemplate t in _serverTemplates)
              if (t.flow != null)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ActionChip(
                    avatar: const Icon(Icons.cloud_outlined, size: 16),
                    label: Text(t.name),
                    backgroundColor: ColorManager.lightPrimary,
                    side: const BorderSide(color: ColorManager.borderDark),
                    onPressed: () => _applyFlow(
                      t.flow!.deepCopy(),
                      'حطيت قالب «${t.name}» من السيرفر على اللوحة.',
                    ),
                  ),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelsRow() {
    Widget btn(IconData icon, String label, VoidCallback onTap) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: OutlinedButton.icon(
          onPressed: onTap,
          icon: Icon(icon, size: 18),
          label: Text(label),
          style: OutlinedButton.styleFrom(
            foregroundColor: ColorManager.textPrimary,
            side: const BorderSide(color: ColorManager.borderDark),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      );
    }

    return Container(
      color: ColorManager.surface,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: <Widget>[
            btn(Icons.bolt_outlined, 'النشاط', () {
              showCompanySheet(
                context,
                CompanyActivitySheet(service: _service),
              );
            }),
            btn(Icons.how_to_reg_outlined, 'الموافقات', () {
              showCompanySheet(
                context,
                CompanyApprovalsSheet(service: _service),
              );
            }),
            btn(Icons.lightbulb_outline, 'اقتراح المدرب', () {
              showCompanySheet(
                context,
                CompanySuggestionsSheet(
                  service: _service,
                  onApplyFlow: (CompanyFlowDefinition flow) =>
                      _applyFlow(flow, 'اتطبق اقتراح المدرب على الفلو.'),
                  onAddNodeType: (String type) =>
                      _addNode(type, _nextFreePosition()),
                ),
              );
            }),
            btn(Icons.swap_horiz, 'التحويلات', () {
              showCompanySheet(
                context,
                CompanyTransferSheet(service: _service),
              );
            }),
            btn(Icons.cell_tower_outlined, 'حالة القنوات', () {
              showCompanySheet(
                context,
                CompanyChannelsSheet(service: _service),
              );
            }),
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: FilledButton.icon(
                onPressed: _companyBusy ? null : () => _toggleCompany(false),
                style: FilledButton.styleFrom(
                  backgroundColor: ColorManager.error,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.stop_circle_outlined, size: 18),
                label: const Text('إيقاف الشركة كلها'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPalette() {
    return Container(
      color: ColorManager.surface,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: CompanyFlowNodeType.all.map((String type) {
            final Widget chip = Container(
              margin: const EdgeInsetsDirectional.only(end: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: ColorManager.surface,
                border: Border.all(color: ColorManager.borderDark),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  CompanyFlowServiceIcon(type: type, size: 26),
                  const SizedBox(width: 6),
                  Text(
                    CompanyFlowNodeType.titleOf(type),
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            );
            return Draggable<String>(
              data: type,
              feedback: Material(
                color: Colors.transparent,
                child: Opacity(opacity: 0.9, child: chip),
              ),
              childWhenDragging: Opacity(opacity: 0.4, child: chip),
              child: GestureDetector(
                onTap: () => _addNode(type, _nextFreePosition()),
                child: chip,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildCanvas() {
    return DragTarget<String>(
      onAcceptWithDetails: (DragTargetDetails<String> details) {
        final RenderBox? box = context.findRenderObject() as RenderBox?;
        Offset local = details.offset;
        if (box != null) local = box.globalToLocal(details.offset);
        // تقريب كافٍ لمرحلة 1: الإفلات يضع الخطوة قرب مكان الإصبع،
        // وصاحب المحل يسحبها بعدها بدقة على اللوحة.
        final Matrix4 matrix = _transform.value;
        final double scale = matrix.getMaxScaleOnAxis();
        final Offset translation = Offset(
          matrix.getTranslation().x,
          matrix.getTranslation().y,
        );
        final Offset canvasPoint = (local - translation) / scale;
        _addNode(details.data, canvasPoint);
      },
      builder:
          (
            BuildContext context,
            List<String?> candidate,
            List<dynamic> rejected,
          ) {
            return InteractiveViewer(
              transformationController: _transform,
              panEnabled: _panEnabled,
              minScale: 0.35,
              maxScale: 2.2,
              boundaryMargin: const EdgeInsets.all(240),
              child: SizedBox(
                width: _canvasWidth,
                height: _canvasHeight,
                child: Stack(
                  children: <Widget>[
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _CanvasPainter(
                          nodes: _flow.nodes,
                          edges: _flow.edges,
                          nodeWidth: _nodeWidth,
                          nodeHeight: _nodeHeight,
                        ),
                      ),
                    ),
                    ..._flow.nodes.map(_buildNode),
                  ],
                ),
              ),
            );
          },
    );
  }

  Widget _buildNode(CompanyFlowNode node) {
    final bool selected = _selectedNodeId == node.id;
    final bool connecting = _connectFromId == node.id;
    return Positioned(
      left: node.x,
      top: node.y,
      width: _nodeWidth,
      height: _nodeHeight,
      child: GestureDetector(
        onTap: () => _onNodeTap(node),
        onPanStart: (_) {
          _pushUndo();
          setState(() {
            _panEnabled = false;
            _selectedNodeId = node.id;
          });
        },
        onPanUpdate: (DragUpdateDetails details) {
          final double scale = _transform.value.getMaxScaleOnAxis();
          setState(() {
            node.x = (node.x + details.delta.dx / scale).clamp(
              0,
              _canvasWidth - _nodeWidth,
            );
            node.y = (node.y + details.delta.dy / scale).clamp(
              0,
              _canvasHeight - _nodeHeight,
            );
          });
        },
        onPanEnd: (_) => setState(() => _panEnabled = true),
        child: Column(
          children: <Widget>[
            Stack(
              clipBehavior: Clip.none,
              children: <Widget>[
                Container(
                  width: 76,
                  height: 76,
                  decoration: BoxDecoration(
                    color: ColorManager.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: connecting
                          ? ColorManager.brandGreen
                          : selected
                          ? ColorManager.primary
                          : ColorManager.borderDark,
                      width: selected || connecting ? 2.2 : 1.2,
                    ),
                    boxShadow: const <BoxShadow>[
                      BoxShadow(
                        color: Color(0x14000000),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: CompanyFlowServiceIcon(type: node.type, size: 44),
                  ),
                ),
                PositionedDirectional(
                  start: -9,
                  top: 29,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _connectFromId = connecting ? null : node.id;
                        _selectedNodeId = node.id;
                        _status = connecting
                            ? ''
                            : 'دوس على الخطوة اللي عاوز توصلها بعد «${CompanyFlowNodeType.titleOf(node.type)}».';
                      });
                    },
                    child: Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        color: connecting
                            ? ColorManager.brandGreen
                            : ColorManager.surface,
                        shape: BoxShape.circle,
                        border: Border.all(color: ColorManager.textTertiary),
                      ),
                      child: Icon(
                        Icons.add,
                        size: 12,
                        color: connecting
                            ? Colors.white
                            : ColorManager.textSecondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              CompanyFlowNodeType.titleOf(node.type),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: ColorManager.textPrimary,
              ),
            ),
            Text(
              CompanyFlowNodeType.descriptionOf(node.type),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                color: ColorManager.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbar() {
    return Container(
      color: ColorManager.surface,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: <Widget>[
          Expanded(
            child: FilledButton.icon(
              onPressed: _dryRunning ? null : _dryRun,
              style: FilledButton.styleFrom(
                backgroundColor: ColorManager.primary,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.play_arrow),
              label: Text(
                _dryRunning ? 'بجرّب…' : 'جرّب الفلو',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: () {
              setState(
                () => _messages.add(
                  _ChatMessage(false, _explainFlow()),
                ),
              );
            },
            icon: const Icon(Icons.route_outlined),
            label: const Text('اشرح لي'),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'تراجع',
            onPressed: _undoStack.isEmpty ? null : _undo,
            icon: const Icon(Icons.undo),
          ),
          IconButton(
            tooltip: 'حذف الخطوة المحددة',
            onPressed: _selectedNodeId == null ? null : _deleteSelected,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }

  Widget _buildChat() {
    return Container(
      color: ColorManager.surface,
      child: Column(
        children: <Widget>[
          const Divider(height: 1, color: ColorManager.border),
          Expanded(
            child: ListView.builder(
              controller: _chatScroll,
              padding: const EdgeInsets.all(12),
              itemCount: _messages.length,
              itemBuilder: (BuildContext context, int index) {
                final _ChatMessage message = _messages[index];
                return Align(
                  alignment: message.fromOwner
                      ? AlignmentDirectional.centerStart
                      : AlignmentDirectional.centerEnd,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    constraints: const BoxConstraints(maxWidth: 520),
                    decoration: BoxDecoration(
                      color: message.fromOwner
                          ? ColorManager.surfaceMuted
                          : ColorManager.lightPrimary,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (message.source.isNotEmpty) ...<Widget>[
                          Text(
                            message.source,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: ColorManager.darkPrimary,
                            ),
                          ),
                          const SizedBox(height: 3),
                        ],
                        Text(
                          message.text,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.55,
                            color: ColorManager.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _chatController,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendChat(),
                    decoration: InputDecoration(
                      hintText: 'اكتب للوكيل يكمل أو يعدل الفلو…',
                      filled: true,
                      fillColor: ColorManager.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: ColorManager.borderDark,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: const BorderSide(
                          color: ColorManager.borderDark,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _chatSending ? null : _sendChat,
                  style: FilledButton.styleFrom(
                    backgroundColor: ColorManager.brandGreen,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(_chatSending ? 'بيفكر…' : 'ابعت'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  final List<CompanyFlowNode> nodes;
  final List<CompanyFlowEdge> edges;
  final double nodeWidth;
  final double nodeHeight;

  const _CanvasPainter({
    required this.nodes,
    required this.edges,
    required this.nodeWidth,
    required this.nodeHeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = ColorManager.background,
    );
    final Paint dot = Paint()..color = const Color(0xFFD8CFC4);
    for (double x = 9; x < size.width; x += 18) {
      for (double y = 9; y < size.height; y += 18) {
        canvas.drawCircle(Offset(x, y), 1.15, dot);
      }
    }

    final Map<String, CompanyFlowNode> byId = <String, CompanyFlowNode>{
      for (final CompanyFlowNode node in nodes) node.id: node,
    };
    final Paint line = Paint()
      ..color = const Color(0xFF9C938E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    final Paint port = Paint()..color = ColorManager.surface;
    final Paint portBorder = Paint()
      ..color = const Color(0xFF9C938E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    for (final CompanyFlowEdge edge in edges) {
      final CompanyFlowNode? from = byId[edge.fromId];
      final CompanyFlowNode? to = byId[edge.toId];
      if (from == null || to == null) continue;
      final Offset start = Offset(from.x + 21, from.y + 38);
      final Offset end = Offset(to.x + nodeWidth - 21, to.y + 38);
      final double bend = math.max(50, (start.dx - end.dx).abs() * 0.45);
      final Path path = Path()
        ..moveTo(start.dx, start.dy)
        ..cubicTo(
          start.dx - bend,
          start.dy,
          end.dx + bend,
          end.dy,
          end.dx,
          end.dy,
        );
      canvas.drawPath(path, line);
      canvas.drawCircle(start, 5, port);
      canvas.drawCircle(start, 5, portBorder);
      canvas.drawCircle(end, 5, port);
      canvas.drawCircle(end, 5, portBorder);
    }
  }

  @override
  bool shouldRepaint(covariant _CanvasPainter oldDelegate) => true;
}

class _DryRunSheet extends StatelessWidget {
  final CompanyFlowDryRunResult result;

  const _DryRunSheet({required this.result});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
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
              const Text(
                'تجربة جافة — لم يُرسل شيء',
                style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 6),
              const Text(
                'دي محاكاة بس عشان تشوف الشركة كانت هتعمل إيه. '
                'مفيش رسالة اتبعتت ومفيش فلوس اتسجلت.',
                style: TextStyle(color: ColorManager.textSecondary),
              ),
              const SizedBox(height: 14),
              if (result.recipients.isEmpty)
                const Text(
                  'مفيش أقساط متأخرة عندك دلوقتي، فالشركة مش هتبعت لحد.',
                  style: TextStyle(fontWeight: FontWeight.w700),
                )
              else ...<Widget>[
                Text(
                  'كان هيتبعت لـ ${result.recipients.length} عميل:',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 260),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: result.recipients.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (BuildContext context, int index) {
                      final CompanyFlowDryRunRecipient r =
                          result.recipients[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(r.customerName),
                        subtitle: Text(
                          'متأخر ${r.daysOverdue} يوم • الاستحقاق ${r.dueDate}'
                          '${r.hasPhone ? '' : ' • مفيش موبايل'}'
                          '${r.hasEmail ? '' : ' • مفيش إيميل'}',
                        ),
                        trailing: Text(
                          '${r.amount.toStringAsFixed(2)} ج.م',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: ColorManager.brandGreen,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
              if (result.sampleMessage.isNotEmpty) ...<Widget>[
                const SizedBox(height: 14),
                const Text(
                  'عينة الرسالة:',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: ColorManager.background,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: ColorManager.border),
                  ),
                  child: Text(result.sampleMessage),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
