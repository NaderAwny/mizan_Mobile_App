import 'company_flow_models.dart';

/// نماذج شركة ميزان (لوحة/نشاط/موافقات/اقتراحات/قنوات).
/// التحليل مرن عمدًا: يقبل أسماء حقول بديلة من الباك إند، ولا يخترع أرقامًا
/// عند غياب الحقل (null يعني «غير مؤكد» ويظهر كده في الواجهة).

Map<String, dynamic> asMap(dynamic v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

List<Map<String, dynamic>> asMapList(dynamic v) {
  if (v is List) {
    return v
        .whereType<Map<dynamic, dynamic>>()
        .map((Map<dynamic, dynamic> e) => Map<String, dynamic>.from(e))
        .toList();
  }
  if (v is Map) {
    for (final String k in <String>['items', 'data', 'results', 'list']) {
      if (v[k] is List) return asMapList(v[k]);
    }
  }
  return <Map<String, dynamic>>[];
}

double? asDouble(dynamic v) {
  if (v is num) return v.toDouble();
  if (v is String) return double.tryParse(v.replaceAll(',', ''));
  return null;
}

int? asInt(dynamic v) {
  if (v is num) return v.toInt();
  if (v is String) return int.tryParse(v);
  return null;
}

bool? asBool(dynamic v) {
  if (v is bool) return v;
  if (v is String) {
    if (v.toLowerCase() == 'true') return true;
    if (v.toLowerCase() == 'false') return false;
  }
  return null;
}

String asText(dynamic v) => v?.toString().trim() ?? '';

String firstText(Map<String, dynamic> m, List<String> keys) {
  for (final String k in keys) {
    final String t = asText(m[k]);
    if (t.isNotEmpty) return t;
  }
  return '';
}

class CompanyDashboard {
  final bool? running;
  final double? resultEgp;
  final int? pendingApprovals;
  final int? messagesSent;
  final int? promises;
  final String statusText;
  final String latestActivity;
  final Map<String, bool?> channels;

  const CompanyDashboard({
    this.running,
    this.resultEgp,
    this.pendingApprovals,
    this.messagesSent,
    this.promises,
    this.statusText = '',
    this.latestActivity = '',
    this.channels = const <String, bool?>{},
  });

  factory CompanyDashboard.parse(dynamic data) {
    final Map<String, dynamic> m = asMap(data);
    final Map<String, bool?> channels = <String, bool?>{};
    final dynamic rawChannels = m['channels'] ?? m['channelStatus'];
    if (rawChannels is Map) {
      rawChannels.forEach((dynamic k, dynamic v) {
        channels[k.toString()] =
            v is Map ? asBool(asMap(v)['enabled'] ?? asMap(v)['active']) : asBool(v);
      });
    } else if (rawChannels is List) {
      for (final Map<String, dynamic> c in asMapList(rawChannels)) {
        final String name = firstText(c, <String>['name', 'channel', 'key', 'type']);
        if (name.isNotEmpty) {
          channels[name] = asBool(c['enabled'] ?? c['active'] ?? c['isEnabled']);
        }
      }
    }
    final dynamic latest = m['latestActivity'] ?? m['lastActivity'];
    return CompanyDashboard(
      running: asBool(m['running'] ?? m['isRunning'] ?? m['enabled'] ?? m['isEnabled']),
      resultEgp: asDouble(
        m['resultEgp'] ?? m['collectedEgp'] ?? m['totalCollected'] ??
            m['result'] ?? m['collectedAmount'] ?? m['recoveredEgp'],
      ),
      pendingApprovals: asInt(
        m['pendingApprovals'] ?? m['pendingApprovalsCount'] ?? m['approvalsPending'],
      ),
      messagesSent: asInt(m['messagesSent'] ?? m['sentCount']),
      promises: asInt(m['promises'] ?? m['promisesCount']),
      statusText: firstText(m, <String>['statusText', 'status', 'message']),
      latestActivity: latest is Map
          ? firstText(asMap(latest), <String>['title', 'message', 'description', 'text'])
          : asText(latest),
      channels: channels,
    );
  }
}

class CompanyActivityItem {
  final String id;
  final String title;
  final String detail;
  final String timeText;
  final String kind;

  const CompanyActivityItem({
    required this.id,
    required this.title,
    this.detail = '',
    this.timeText = '',
    this.kind = '',
  });

  factory CompanyActivityItem.parse(Map<String, dynamic> m) {
    return CompanyActivityItem(
      id: firstText(m, <String>['id', 'activityId']),
      title: firstText(m, <String>['title', 'message', 'description', 'text', 'action']),
      detail: firstText(m, <String>['detail', 'details', 'customerName', 'subtitle']),
      timeText: firstText(m, <String>['createdAt', 'time', 'at', 'timestamp', 'date']),
      kind: firstText(m, <String>['kind', 'type', 'channel']),
    );
  }
}

class CompanyApproval {
  final String id;
  final String title;
  final String detail;
  final double? amount;
  final String kind;
  final String status;

  const CompanyApproval({
    required this.id,
    required this.title,
    this.detail = '',
    this.amount,
    this.kind = '',
    this.status = 'pending',
  });

  bool get isPending =>
      status.isEmpty || status.toLowerCase() == 'pending' || status == 'منتظرة';

  factory CompanyApproval.parse(Map<String, dynamic> m) {
    return CompanyApproval(
      id: firstText(m, <String>['id', 'approvalId']),
      title: firstText(m, <String>['title', 'summary', 'message', 'description']),
      detail: firstText(m, <String>[
        'detail', 'details', 'customerName', 'senderName', 'reference', 'channel',
      ]),
      amount: asDouble(m['amount'] ?? m['amountEgp']),
      kind: firstText(m, <String>['kind', 'type']),
      status: firstText(m, <String>['status', 'state']),
    );
  }
}

class CompanySuggestion {
  final String id;
  final String title;
  final String detail;
  final String nodeType;

  const CompanySuggestion({
    required this.id,
    required this.title,
    this.detail = '',
    this.nodeType = '',
  });

  factory CompanySuggestion.parse(Map<String, dynamic> m) {
    return CompanySuggestion(
      id: firstText(m, <String>['id', 'suggestionId']),
      title: firstText(m, <String>['title', 'message', 'text', 'summary']),
      detail: firstText(m, <String>['detail', 'details', 'reason', 'description']),
      nodeType: firstText(m, <String>[
        'nodeType', 'stepType', 'actionType', 'suggestedNodeType', 'type',
      ]),
    );
  }
}

class CompanyTemplate {
  final String id;
  final String name;
  final String description;
  final CompanyFlowDefinition? flow;

  const CompanyTemplate({
    required this.id,
    required this.name,
    this.description = '',
    this.flow,
  });

  factory CompanyTemplate.parse(Map<String, dynamic> m) {
    final String name = firstText(m, <String>['name', 'title']);
    CompanyFlowDefinition? flow =
        CompanyFlowDefinition.tryParse(m['flow'] ?? m['definition'] ?? m);
    if (flow != null && name.isNotEmpty) flow.name = name;
    return CompanyTemplate(
      id: firstText(m, <String>['id', 'key', 'slug']),
      name: name,
      description: firstText(m, <String>['description', 'detail', 'subtitle']),
      flow: flow,
    );
  }
}

class CompanyChatResult {
  final String reply;
  final String explanation;
  final bool usedGemini;
  final CompanyFlowDefinition? flow;

  const CompanyChatResult({
    required this.reply,
    this.explanation = '',
    this.usedGemini = false,
    this.flow,
  });

  factory CompanyChatResult.parse(dynamic data) {
    final Map<String, dynamic> m = asMap(data);
    return CompanyChatResult(
      reply: firstText(m, <String>['reply', 'message', 'text']),
      explanation: firstText(m, <String>['explanation', 'explain', 'howItWorks']),
      usedGemini: asBool(m['usedGemini'] ?? m['gemini']) ?? false,
      flow: CompanyFlowDefinition.tryParse(m['flow'] ?? m['definition']),
    );
  }
}

class CustomerCardLink {
  final String token;
  final String url;
  final String qrPayload;

  const CustomerCardLink({this.token = '', this.url = '', this.qrPayload = ''});

  String get qrData => qrPayload.isNotEmpty ? qrPayload : url;

  factory CustomerCardLink.parse(dynamic data) {
    final Map<String, dynamic> m = asMap(data);
    return CustomerCardLink(
      token: asText(m['token']),
      url: firstText(m, <String>['url', 'link', 'cardUrl']),
      qrPayload: firstText(m, <String>['qrPayload', 'qr', 'qrData']),
    );
  }
}

class TelegramStatus {
  final bool? botConfigured;
  final bool? ownerLinked;
  final bool? contactLinked;
  final String detail;

  const TelegramStatus({this.botConfigured, this.ownerLinked, this.contactLinked, this.detail = ''});

  /// مفعّلة فعلًا فقط لو السيرفر قال كده صراحة.
  bool get isActive => botConfigured == true && (ownerLinked == true || contactLinked == true);

  factory TelegramStatus.parse(dynamic data) {
    final Map<String, dynamic> m = asMap(data);
    return TelegramStatus(
      botConfigured: asBool(m['botConfigured'] ?? m['configured'] ?? m['enabled'] ?? m['isEnabled']),
      ownerLinked: asBool(m['ownerLinked'] ?? m['linked'] ?? m['isLinked']),
      contactLinked: asBool(m['contactLinked'] ?? m['customerLinked']),
      detail: firstText(m, <String>['detail', 'message', 'statusText', 'status']),
    );
  }
}

class TelegramLinkCode {
  final String code;
  final String deepLink;
  final String qrPayload;

  const TelegramLinkCode({this.code = '', this.deepLink = '', this.qrPayload = ''});

  String get qrData => qrPayload.isNotEmpty ? qrPayload : deepLink;

  factory TelegramLinkCode.parse(dynamic data) {
    final Map<String, dynamic> m = asMap(data);
    return TelegramLinkCode(
      code: asText(m['code'] ?? m['linkCode']),
      deepLink: firstText(m, <String>['deepLink', 'url', 'link']),
      qrPayload: firstText(m, <String>['qrPayload', 'qr', 'qrData']),
    );
  }
}
