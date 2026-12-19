import 'dart:convert';

/// أنواع خطوات الفلو في مرحلة 1. القيم النصية هي نفسها المرسلة للباك إند.
class CompanyFlowNodeType {
  static const String triggerOverdue = 'trigger_overdue';
  static const String customerCard = 'customer_card';
  static const String telegram = 'telegram';
  static const String geminiReply = 'gemini_reply';
  static const String ownerApproval = 'owner_approval';
  static const String waitFollowup = 'wait_followup';
  static const String gmailNotify = 'gmail_notify';
  static const String triggerUpcoming = 'trigger_upcoming';
  static const String triggerInactive = 'trigger_inactive';
  static const String weeklySummary = 'weekly_summary';

  static const List<String> all = <String>[
    triggerOverdue,
    customerCard,
    telegram,
    geminiReply,
    ownerApproval,
    waitFollowup,
    gmailNotify,
    triggerUpcoming,
    triggerInactive,
    weeklySummary,
  ];

  static String titleOf(String type) {
    switch (type) {
      case triggerOverdue:
        return 'قسط اتأخر';
      case customerCard:
        return 'كارت العميل';
      case telegram:
        return 'Telegram';
      case geminiReply:
        return 'Gemini يفهم الرد';
      case ownerApproval:
        return 'موافقة صاحب المحل';
      case waitFollowup:
        return 'استنى وتابع';
      case gmailNotify:
        return 'إيميل Gmail';
      case triggerUpcoming:
        return 'ميعاد قرب';
      case triggerInactive:
        return 'عميل اختفى';
      case weeklySummary:
        return 'ملخص أسبوعي';
      default:
        return type;
    }
  }

  static String descriptionOf(String type) {
    switch (type) {
      case triggerOverdue:
        return 'بعد يوم من الميعاد';
      case customerCard:
        return 'إشعار Firebase';
      case telegram:
        return 'لو مربوط';
      case geminiReply:
        return 'وعد • دفع • ظرف';
      case ownerApproval:
        return 'قبل تسجيل أي فلوس';
      case waitFollowup:
        return '3 أيام';
      case gmailNotify:
        return 'تنبيه بالإيميل';
      case triggerUpcoming:
        return 'قبل الميعاد بيوم';
      case triggerInactive:
        return 'ما اشتراش من فترة';
      case weeklySummary:
        return 'أرقام الأسبوع ليك';
      default:
        return '';
    }
  }
}

class CompanyFlowNode {
  final String id;
  final String type;
  double x;
  double y;

  CompanyFlowNode({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
  });

  Map<String, dynamic> toJson() => <String, dynamic>{
    'id': id,
    'type': type,
    'x': x,
    'y': y,
  };

  factory CompanyFlowNode.fromJson(Map<String, dynamic> json) {
    return CompanyFlowNode(
      id: json['id']?.toString() ?? '',
      type: json['type']?.toString() ?? CompanyFlowNodeType.customerCard,
      x: (json['x'] as num?)?.toDouble() ?? 40,
      y: (json['y'] as num?)?.toDouble() ?? 40,
    );
  }

  CompanyFlowNode copy() =>
      CompanyFlowNode(id: id, type: type, x: x, y: y);
}

class CompanyFlowEdge {
  final String fromId;
  final String toId;

  const CompanyFlowEdge({required this.fromId, required this.toId});

  Map<String, dynamic> toJson() => <String, dynamic>{
    'from': fromId,
    'to': toId,
  };

  factory CompanyFlowEdge.fromJson(Map<String, dynamic> json) {
    return CompanyFlowEdge(
      fromId: (json['from'] ?? json['fromId'])?.toString() ?? '',
      toId: (json['to'] ?? json['toId'])?.toString() ?? '',
    );
  }
}

class CompanyFlowDefinition {
  String name;
  bool enabled;
  List<CompanyFlowNode> nodes;
  List<CompanyFlowEdge> edges;

  CompanyFlowDefinition({
    required this.name,
    required this.enabled,
    required this.nodes,
    required this.edges,
  });

  /// قالب «حصّل فلوسي» الجاهز.
  factory CompanyFlowDefinition.collectTemplate() {
    return CompanyFlowDefinition(
      name: 'حصّل فلوسي',
      enabled: false,
      nodes: <CompanyFlowNode>[
        CompanyFlowNode(
          id: 'n1',
          type: CompanyFlowNodeType.triggerOverdue,
          x: 700,
          y: 60,
        ),
        CompanyFlowNode(
          id: 'n2',
          type: CompanyFlowNodeType.customerCard,
          x: 500,
          y: 60,
        ),
        CompanyFlowNode(
          id: 'n3',
          type: CompanyFlowNodeType.telegram,
          x: 300,
          y: 190,
        ),
        CompanyFlowNode(
          id: 'n4',
          type: CompanyFlowNodeType.geminiReply,
          x: 110,
          y: 320,
        ),
        CompanyFlowNode(
          id: 'n5',
          type: CompanyFlowNodeType.ownerApproval,
          x: 420,
          y: 350,
        ),
        CompanyFlowNode(
          id: 'n6',
          type: CompanyFlowNodeType.waitFollowup,
          x: 680,
          y: 350,
        ),
      ],
      edges: const <CompanyFlowEdge>[
        CompanyFlowEdge(fromId: 'n1', toId: 'n2'),
        CompanyFlowEdge(fromId: 'n2', toId: 'n3'),
        CompanyFlowEdge(fromId: 'n3', toId: 'n4'),
        CompanyFlowEdge(fromId: 'n4', toId: 'n5'),
        CompanyFlowEdge(fromId: 'n5', toId: 'n6'),
      ],
    );
  }


  static CompanyFlowDefinition _chain(String name, List<String> types) {
    final List<CompanyFlowNode> nodes = <CompanyFlowNode>[];
    for (int i = 0; i < types.length; i++) {
      nodes.add(CompanyFlowNode(
        id: 'n${i + 1}',
        type: types[i],
        x: 700 - (i % 4) * 200,
        y: 60 + (i ~/ 4) * 170,
      ));
    }
    return CompanyFlowDefinition(
      name: name,
      enabled: false,
      nodes: nodes,
      edges: <CompanyFlowEdge>[
        for (int i = 0; i + 1 < nodes.length; i++)
          CompanyFlowEdge(fromId: nodes[i].id, toId: nodes[i + 1].id),
      ],
    );
  }

  /// قالب «فكّر قبل الميعاد»: تذكير ودي قبل الاستحقاق.
  factory CompanyFlowDefinition.remindBeforeTemplate() => _chain(
        'فكّر قبل الميعاد',
        const <String>[
          CompanyFlowNodeType.triggerUpcoming,
          CompanyFlowNodeType.customerCard,
          CompanyFlowNodeType.telegram,
          CompanyFlowNodeType.geminiReply,
          CompanyFlowNodeType.ownerApproval,
        ],
      );

  /// قالب «رجّع اللي اختفوا»: عملاء ما اشتروش من فترة.
  factory CompanyFlowDefinition.reviveTemplate() => _chain(
        'رجّع اللي اختفوا',
        const <String>[
          CompanyFlowNodeType.triggerInactive,
          CompanyFlowNodeType.customerCard,
          CompanyFlowNodeType.telegram,
          CompanyFlowNodeType.geminiReply,
          CompanyFlowNodeType.waitFollowup,
        ],
      );

  /// قالب «لخّص أسبوعي»: ملخص أرقام الأسبوع لصاحب المحل.
  factory CompanyFlowDefinition.weeklySummaryTemplate() => _chain(
        'لخّص أسبوعي',
        const <String>[
          CompanyFlowNodeType.weeklySummary,
          CompanyFlowNodeType.geminiReply,
          CompanyFlowNodeType.gmailNotify,
        ],
      );

  /// من الصفر: لوحة فاضية يبنيها صاحب المحل بنفسه.
  factory CompanyFlowDefinition.blank() => CompanyFlowDefinition(
        name: 'فلو جديد',
        enabled: false,
        nodes: <CompanyFlowNode>[],
        edges: <CompanyFlowEdge>[],
      );

  Map<String, dynamic> definitionToJson() => <String, dynamic>{
    'nodes': nodes.map((CompanyFlowNode n) => n.toJson()).toList(),
    'edges': edges.map((CompanyFlowEdge e) => e.toJson()).toList(),
  };

  Map<String, dynamic> toJson() => <String, dynamic>{
    'name': name,
    'enabled': enabled,
    'definition': definitionToJson(),
    'definitionJson': jsonEncode(definitionToJson()),
  };

  String encode() => jsonEncode(toJson());

  static CompanyFlowDefinition? tryParse(dynamic data) {
    try {
      if (data is String) {
        if (data.trim().isEmpty) return null;
        data = jsonDecode(data);
      }
      if (data is! Map) return null;
      final Map<String, dynamic> map = Map<String, dynamic>.from(data);
      dynamic definition = map['definition'];
      if (definition == null && map['definitionJson'] is String) {
        definition = jsonDecode(map['definitionJson'] as String);
      }
      if (definition is String) definition = jsonDecode(definition);
      if (definition is! Map) return null;
      final Map<String, dynamic> def = Map<String, dynamic>.from(definition);
      final List<dynamic> rawNodes =
          (def['nodes'] as List<dynamic>?) ?? <dynamic>[];
      final List<dynamic> rawEdges =
          (def['edges'] as List<dynamic>?) ?? <dynamic>[];
      final List<CompanyFlowNode> nodes = rawNodes
          .whereType<Map<dynamic, dynamic>>()
          .map(
            (Map<dynamic, dynamic> e) => CompanyFlowNode.fromJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .where((CompanyFlowNode n) => n.id.isNotEmpty)
          .toList();
      final Set<String> ids = nodes.map((CompanyFlowNode n) => n.id).toSet();
      final List<CompanyFlowEdge> edges = rawEdges
          .whereType<Map<dynamic, dynamic>>()
          .map(
            (Map<dynamic, dynamic> e) => CompanyFlowEdge.fromJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .where(
            (CompanyFlowEdge e) =>
                ids.contains(e.fromId) && ids.contains(e.toId),
          )
          .toList();
      return CompanyFlowDefinition(
        name: map['name']?.toString() ?? 'حصّل فلوسي',
        enabled: map['enabled'] == true,
        nodes: nodes,
        edges: edges,
      );
    } catch (_) {
      return null;
    }
  }

  CompanyFlowDefinition deepCopy() {
    return CompanyFlowDefinition(
      name: name,
      enabled: enabled,
      nodes: nodes.map((CompanyFlowNode n) => n.copy()).toList(),
      edges: List<CompanyFlowEdge>.from(edges),
    );
  }
}

class CompanyFlowDryRunRecipient {
  final String customerName;
  final double amount;
  final String dueDate;
  final int daysOverdue;
  final bool hasPhone;
  final bool hasEmail;

  const CompanyFlowDryRunRecipient({
    required this.customerName,
    required this.amount,
    required this.dueDate,
    required this.daysOverdue,
    required this.hasPhone,
    required this.hasEmail,
  });

  factory CompanyFlowDryRunRecipient.fromJson(Map<String, dynamic> json) {
    return CompanyFlowDryRunRecipient(
      customerName:
          (json['customerName'] ?? json['name'] ?? 'عميل').toString(),
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      dueDate: (json['dueDate'] ?? json['dueDateUtc'] ?? '').toString(),
      daysOverdue: (json['daysOverdue'] as num?)?.toInt() ?? 0,
      hasPhone: json['hasPhone'] == true,
      hasEmail: json['hasEmail'] == true,
    );
  }
}

class CompanyFlowDryRunResult {
  final bool sent;
  final String sampleMessage;
  final List<CompanyFlowDryRunRecipient> recipients;

  const CompanyFlowDryRunResult({
    required this.sent,
    required this.sampleMessage,
    required this.recipients,
  });

  static CompanyFlowDryRunResult parse(dynamic data) {
    final Map<String, dynamic> map = data is Map
        ? Map<String, dynamic>.from(data)
        : <String, dynamic>{};
    final List<dynamic> raw =
        (map['recipients'] as List<dynamic>?) ??
        (map['items'] as List<dynamic>?) ??
        <dynamic>[];
    return CompanyFlowDryRunResult(
      sent: map['sent'] == true,
      sampleMessage: (map['sampleMessage'] ?? map['message'] ?? '')
          .toString(),
      recipients: raw
          .whereType<Map<dynamic, dynamic>>()
          .map(
            (Map<dynamic, dynamic> e) => CompanyFlowDryRunRecipient.fromJson(
              Map<String, dynamic>.from(e),
            ),
          )
          .toList(),
    );
  }
}
