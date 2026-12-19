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

/// كارت «شركتي دلوقتي» في الرئيسية: نتيجة بالجنيه، حالة الشركة، آخر نشاط،
/// وموافقات مستنية — من السيرفر. لو السيرفر ما ردش يقول كده بصراحة
/// بدل أرقام متخيلة. الضغط يفتح شاشة الفلو.
class CompanyNowCard extends StatefulWidget {
  const CompanyNowCard({super.key});

  @override
  State<CompanyNowCard> createState() => _CompanyNowCardState();
}

class _CompanyNowCardState extends State<CompanyNowCard> {
  CompanyDashboard? _dashboard;
  List<CompanyActivityItem> _activity = <CompanyActivityItem>[];
  int? _pendingApprovals;
  bool _loading = true;
  bool _failed = false;

  CompanyFlowService get _service => CompanyFlowService(getIt<Dio>());

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    CompanyDashboard? dashboard;
    List<CompanyActivityItem> activity = <CompanyActivityItem>[];
    int? pending;
    bool anyOk = false;
    try {
      dashboard = await _service.dashboard();
      anyOk = true;
    } catch (_) {}
    try {
      activity = await _service.activity();
      anyOk = true;
    } catch (_) {}
    try {
      final List<CompanyApproval> approvals = await _service.approvals();
      pending = approvals.where((CompanyApproval a) => a.isPending).length;
      anyOk = true;
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _dashboard = dashboard;
      _activity = activity;
      _pendingApprovals = pending ?? dashboard?.pendingApprovals;
      _failed = !anyOk;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Material(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(22),
        child: InkWell(
          borderRadius: BorderRadius.circular(22),
          onTap: () => context.push(Routes.companyFlowRoute),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: ColorManager.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    const Expanded(
                      child: Text(
                        'شركتي دلوقتي',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          color: ColorManager.textPrimary,
                        ),
                      ),
                    ),
                    _statusChip(),
                    const SizedBox(width: 8),
                    const Text(
                      'افتح الفلو ›',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: ColorManager.darkPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _body(),
                const SizedBox(height: 14),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: <Widget>[
                      _miniNode(CompanyFlowNodeType.triggerOverdue),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.customerCard),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.telegram),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.geminiReply),
                      _connector(),
                      _miniNode(CompanyFlowNodeType.ownerApproval),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statusChip() {
    final bool? running = _dashboard?.running;
    final String label = _loading
        ? 'بجيب الحالة…'
        : _failed
            ? 'الحالة غير مؤكدة'
            : running == true
                ? 'الشركة شغالة'
                : running == false
                    ? 'الشركة واقفة'
                    : 'الحالة غير مؤكدة';
    final Color color = running == true && !_failed
        ? ColorManager.brandGreen
        : ColorManager.textSecondary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: color,
        ),
      ),
    );
  }

  Widget _body() {
    if (_loading) {
      return const Text(
        'بجيب نتيجة شركتك ونشاطها من السيرفر…',
        style: TextStyle(fontSize: 13, color: ColorManager.textSecondary),
      );
    }
    if (_failed) {
      return const Text(
        'ما قدرتش أوصل لبيانات الشركة على السيرفر دلوقتي، فمش هعرض أرقام '
        'مش متأكد منها. افتح الفلو وجرّب، أو راجع الاتصال.',
        style: TextStyle(
          fontSize: 13,
          height: 1.6,
          color: ColorManager.textSecondary,
        ),
      );
    }
    final CompanyDashboard? d = _dashboard;
    final String latest = _activity.isNotEmpty
        ? _activity.first.title
        : (d?.latestActivity ?? '');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: _metric(
                'النتيجة لحد دلوقتي',
                d?.resultEgp == null ? 'لسه غير مؤكدة' : moneyText(d!.resultEgp),
              ),
            ),
            Expanded(
              child: _metric(
                'موافقات مستنياك',
                _pendingApprovals == null ? 'غير مؤكد' : '$_pendingApprovals',
              ),
            ),
          ],
        ),
        if (latest.isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Icon(
                Icons.bolt_outlined,
                size: 17,
                color: ColorManager.darkPrimary,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  'آخر نشاط: $latest',
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: ColorManager.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _metric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: ColorManager.textSecondary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: ColorManager.brandGreen,
          ),
        ),
      ],
    );
  }

  Widget _miniNode(String type) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 54,
          height: 54,
          decoration: BoxDecoration(
            color: ColorManager.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: ColorManager.borderDark),
          ),
          child: Center(child: CompanyFlowServiceIcon(type: type, size: 32)),
        ),
        const SizedBox(height: 4),
        Text(
          CompanyFlowNodeType.titleOf(type),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: ColorManager.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _connector() {
    return const Padding(
      padding: EdgeInsets.only(bottom: 18),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          SizedBox(
            width: 14,
            child: Divider(color: ColorManager.borderDark, thickness: 1.6),
          ),
          Icon(Icons.circle, size: 5, color: ColorManager.textTertiary),
          SizedBox(
            width: 14,
            child: Divider(color: ColorManager.borderDark, thickness: 1.6),
          ),
        ],
      ),
    );
  }
}
