import 'package:mizan/domain/model/raas/ledger_scan.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';

double _asDouble(Object? v) {
  if (v is num) return v.toDouble();
  return double.tryParse(v?.toString() ?? '') ?? 0;
}

int _asInt(Object? v) {
  if (v is num) return v.round();
  return int.tryParse(v?.toString() ?? '') ?? 0;
}

DateTime? _asDate(Object? v) {
  if (v == null) return null;
  return DateTime.tryParse(v.toString());
}

Map<String, dynamic> _asMap(Object? v) {
  if (v is Map) {
    return v.map((Object? k, Object? val) =>
        MapEntry<String, dynamic>(k.toString(), val));
  }
  return const <String, dynamic>{};
}

/// GET /api/team/overview → data{agents[...], morningReport, weeklyValue, mode}
TeamOverview teamOverviewFromJson(Map<String, dynamic> json) {
  final Map<String, dynamic> data = _asMap(json['data'] ?? json);
  final Object? rawAgents = data['agents'];
  final List<AgentInfo> agents = <AgentInfo>[];
  if (rawAgents is List) {
    for (final Object? raw in rawAgents) {
      if (raw is! Map) continue;
      final String name = raw['name']?.toString().trim() ?? '';
      final String key = raw['key']?.toString().trim() ?? '';
      if (name.isEmpty && key.isEmpty) continue;
      agents.add(
        AgentInfo(
          key: key.isEmpty ? name : key,
          name: name.isEmpty ? key : name,
          description: raw['description']?.toString() ?? '',
          status: raw['status']?.toString() ?? 'idle',
          lastActivity: _asDate(raw['lastActivity']),
        ),
      );
    }
  }
  return TeamOverview(
    agents: agents,
    morningReport: _asMap(data['morningReport']),
    weeklyValue: _asMap(data['weeklyValue']),
    mode: TeamMode.fromString(data['mode']?.toString()),
  );
}

/// POST /api/ledger/scan → data.lines[{...}]
List<LedgerLine> ledgerLinesFromJson(Map<String, dynamic> json) {
  final Map<String, dynamic> data = _asMap(json['data'] ?? json);
  final Object? rawLines = data['lines'];
  if (rawLines is! List) return const <LedgerLine>[];
  final List<LedgerLine> lines = <LedgerLine>[];
  for (int i = 0; i < rawLines.length; i++) {
    final Object? raw = rawLines[i];
    if (raw is! Map) continue;
    double confidence = _asDouble(raw['confidence']);
    // بعض الباك إندات بترجع الثقة 0..100 — نوحّدها 0..1.
    if (confidence > 1) confidence = confidence / 100;
    lines.add(
      LedgerLine(
        id: 'line_$i',
        customerName: raw['customerName']?.toString().trim() ?? '',
        phoneNumber: raw['phoneNumber']?.toString().trim() ?? '',
        operationType: LedgerOperationType.fromRaw(
          raw['operationType'] ?? raw['type'] ?? raw['transactionType'],
        ),
        amount: _asDouble(raw['amount']),
        installmentsCount: _asInt(raw['installmentsCount']) <= 0
            ? 1
            : _asInt(raw['installmentsCount']),
        installmentAmount: _asDouble(raw['installmentAmount']),
        dueDate: _asDate(raw['dueDate']),
        isOverdue: raw['isOverdue'] == true,
        confidence: confidence.clamp(0, 1).toDouble(),
        note: raw['note']?.toString() ?? '',
        // المتابعة مفعّلة افتراضياً بس لو فيه رقم أصلاً — من غير رقم
        // السطر يتسجل عادي وصاحب المحل يفعّلها بعد ما يضيف الرقم.
        followUpEnabled:
            (raw['phoneNumber']?.toString().trim() ?? '').isNotEmpty,
      ),
    );
  }
  return lines;
}
