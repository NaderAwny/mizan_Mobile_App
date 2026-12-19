import 'package:mizan/domain/model/raas/agent_step.dart';

/// وضع تشغيل فريق الوكلاء: مساعد (يأكد قبل أي تنفيذ) أو طيار آلي (بحدود).
enum TeamMode {
  assistant,
  autopilot;

  static TeamMode fromString(String? raw) {
    final String clean = raw?.trim().toLowerCase() ?? '';
    if (clean == 'autopilot' || clean == 'auto' || clean == 'auto_pilot') {
      return TeamMode.autopilot;
    }
    return TeamMode.assistant;
  }
}

class AgentInfo {
  final String key;
  final String name;
  final String description;
  final String status;
  final DateTime? lastActivity;

  const AgentInfo({
    required this.key,
    required this.name,
    this.description = '',
    this.status = 'idle',
    this.lastActivity,
  });

  bool get isWorking {
    final String s = status.trim().toLowerCase();
    return s == 'working' || s == 'running' || s == 'active' || s == 'busy';
  }

  bool get isError {
    final String s = status.trim().toLowerCase();
    return s == 'error' || s == 'failed';
  }
}

/// الوكلاء الخمسة المعروفون — يُستخدموا لسد أي نقص في رد الباك إند
/// (حالة «في الانتظار») بدل ما الشاشة تظهر فاضية.
const List<AgentInfo> kKnownAgents = <AgentInfo>[
  AgentInfo(key: 'manager', name: 'المدير', description: 'بيوزّع الشغل ويراجع النتائج'),
  AgentInfo(key: 'collections', name: 'التحصيل', description: 'بيتابع الأقساط المتأخرة ويذكّر العملاء'),
  AgentInfo(key: 'sales', name: 'المبيعات وإحياء العملاء', description: 'بيرجع العملاء النايمين بعروض مناسبة'),
  AgentInfo(key: 'support', name: 'خدمة العملاء', description: 'بيرد على استفسارات العملاء'),
  AgentInfo(key: 'accountant', name: 'المحاسب والمحلل', description: 'بيحسب الأرباح ويلخّص الأداء'),
];

class TeamOverview {
  final List<AgentInfo> agents;

  /// التقرير الصباحي وإثبات القيمة الأسبوعي: شكلهم الداخلي لسه مفتوح في
  /// العقد ({...}) فبنحتفظ بيهم كخرائط ونعرضهم بمفاتيح معرّبة معروفة.
  final Map<String, dynamic> morningReport;
  final Map<String, dynamic> weeklyValue;
  final TeamMode mode;

  const TeamOverview({
    this.agents = const <AgentInfo>[],
    this.morningReport = const <String, dynamic>{},
    this.weeklyValue = const <String, dynamic>{},
    this.mode = TeamMode.assistant,
  });

  /// دايماً خمسة وكلاء على الشاشة: رد الباك إند أولاً، والناقص من المعروفين.
  List<AgentInfo> get fiveAgents {
    final List<AgentInfo> result = List<AgentInfo>.from(agents);
    final Set<String> keys = result.map((AgentInfo a) => a.key).toSet();
    for (final AgentInfo known in kKnownAgents) {
      if (result.length >= 5) break;
      if (!keys.contains(known.key)) result.add(known);
    }
    return result.take(5).toList(growable: false);
  }
}

/// تسميات عربية لمفاتيح التقارير المعروفة؛ أي مفتاح جديد يظهر زي ما هو.
const Map<String, String> kReportLabels = <String, String>{
  'collectedAmount': 'اتحصّل',
  'collected': 'اتحصّل',
  'collectionsCount': 'عمليات تحصيل',
  'remindersSent': 'تذكيرات اتبعتت',
  'overdueCount': 'أقساط متأخرة',
  'overdueAmount': 'مبلغ متأخر',
  'dueTodayCount': 'مستحق النهاردة',
  'dueTodayAmount': 'مبلغ مستحق النهاردة',
  'newCustomers': 'عملاء جدد',
  'revivedCustomers': 'عملاء رجعوا',
  'salesAmount': 'مبيعات',
  'salesCount': 'عمليات بيع',
  'profit': 'الربح',
  'expenses': 'مصروفات',
  'hoursSaved': 'ساعات اتوفرت',
  'messagesSent': 'رسائل اتبعتت',
  'summary': 'الملخص',
  'text': 'الملخص',
  'date': 'التاريخ',
  'weekStart': 'بداية الأسبوع',
  'totalValue': 'إجمالي القيمة',
};

String reportLabel(String key) => kReportLabels[key] ?? key;

String reportValueText(Object? value) {
  if (value == null) return '—';
  if (value is num) {
    final bool whole = value == value.roundToDouble();
    final String digits = whole
        ? value.round().toString()
        : value.toStringAsFixed(2);
    return _groupThousands(digits);
  }
  if (value is bool) return value ? 'أيوه' : 'لا';
  if (value is List) return value.map(reportValueText).join('، ');
  if (value is Map) {
    return value.entries
        .map((MapEntry<dynamic, dynamic> e) =>
            '${reportLabel(e.key.toString())}: ${reportValueText(e.value)}')
        .join(' • ');
  }
  return value.toString();
}

String _groupThousands(String digits) {
  final bool negative = digits.startsWith('-');
  final String body = negative ? digits.substring(1) : digits;
  final List<String> parts = body.split('.');
  final String intPart = parts.first;
  final StringBuffer out = StringBuffer(negative ? '-' : '');
  for (int i = 0; i < intPart.length; i++) {
    if (i > 0 && (intPart.length - i) % 3 == 0) out.write(',');
    out.write(intPart[i]);
  }
  if (parts.length > 1) out.write('.${parts[1]}');
  return out.toString();
}

/// حدود الطيار الآلي — محفوظة محلياً لحد ما الباك إند يوفّر endpoint لها.
class AutopilotLimits {
  final double maxPerAction;
  final double maxPerDay;
  final bool confirmAboveLimit;

  const AutopilotLimits({
    this.maxPerAction = 1000,
    this.maxPerDay = 5000,
    this.confirmAboveLimit = true,
  });

  AutopilotLimits copyWith({
    double? maxPerAction,
    double? maxPerDay,
    bool? confirmAboveLimit,
  }) {
    return AutopilotLimits(
      maxPerAction: maxPerAction ?? this.maxPerAction,
      maxPerDay: maxPerDay ?? this.maxPerDay,
      confirmAboveLimit: confirmAboveLimit ?? this.confirmAboveLimit,
    );
  }

  /// هل العملية دي محتاجة تأكيد صاحب المحل حتى في وضع الطيار الآلي؟
  bool needsConfirmation(double amount, double spentToday) {
    if (amount > maxPerAction) return true;
    if (spentToday + amount > maxPerDay) return true;
    return false;
  }
}

// إعادة تصدير عشان مستهلكي الفريق يلاقوا حالة الخطوة في مكان واحد.
typedef TeamStepStatus = AgentStepStatus;
