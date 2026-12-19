/// خطوة تنفيذ واحدة من فريق الوكلاء — بتيجي اختيارياً مع رد المساعد:
/// steps[{title, agent, status}] (عقد الباك إند RaaS v2).
enum AgentStepStatus {
  pending,
  running,
  done,
  failed,
  skipped;

  static AgentStepStatus fromString(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'running':
      case 'in_progress':
      case 'inprogress':
      case 'active':
        return AgentStepStatus.running;
      case 'done':
      case 'completed':
      case 'success':
      case 'succeeded':
        return AgentStepStatus.done;
      case 'failed':
      case 'error':
        return AgentStepStatus.failed;
      case 'skipped':
      case 'cancelled':
      case 'canceled':
        return AgentStepStatus.skipped;
      default:
        return AgentStepStatus.pending;
    }
  }
}

class AgentStep {
  final String title;
  final String agent;
  final AgentStepStatus status;

  const AgentStep({
    required this.title,
    this.agent = '',
    this.status = AgentStepStatus.pending,
  });

  AgentStep copyWith({String? title, String? agent, AgentStepStatus? status}) {
    return AgentStep(
      title: title ?? this.title,
      agent: agent ?? this.agent,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => <String, dynamic>{
    'title': title,
    'agent': agent,
    'status': status.name,
  };

  static AgentStep? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final String title = raw['title']?.toString().trim() ?? '';
    if (title.isEmpty) return null;
    return AgentStep(
      title: title,
      agent: raw['agent']?.toString().trim() ?? '',
      status: AgentStepStatus.fromString(raw['status']?.toString()),
    );
  }

  static List<AgentStep> listFromJson(Object? raw) {
    if (raw is! List) return const <AgentStep>[];
    return raw
        .map(AgentStep.fromJson)
        .whereType<AgentStep>()
        .toList(growable: false);
  }

  @override
  bool operator ==(Object other) =>
      other is AgentStep &&
      other.title == title &&
      other.agent == agent &&
      other.status == status;

  @override
  int get hashCode => Object.hash(title, agent, status);
}

/// المفتاح المحجوز جوه payload رد المساعد لحمل الخطوات من غير ما نغيّر
/// شكل AssistantReply/ChatMessage (freezed) — الـ payload أصلاً Map مفتوح.
const String kAgentStepsPayloadKey = 'steps';

List<AgentStep> extractAgentSteps(Object? payload) {
  if (payload is Map) return AgentStep.listFromJson(payload[kAgentStepsPayloadKey]);
  return const <AgentStep>[];
}
