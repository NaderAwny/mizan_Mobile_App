import 'package:mizan/app/utils/extensions.dart';
import 'package:mizan/data/response/assistant_responses/assistant_responses.dart';
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/domain/model/raas/agent_step.dart';

DateTime? parseIsoDateSafe(String? dateStr) {
  if (dateStr == null || dateStr.trim().isEmpty) return null;
  try {
    final String trimmed = dateStr.trim();
    if (!trimmed.endsWith('Z') &&
        !trimmed.contains('+') &&
        !RegExp(r'-\d\d:\d\d').hasMatch(trimmed)) {
      return DateTime.parse('${trimmed}Z').toLocal();
    }
    return DateTime.parse(trimmed).toLocal();
  } catch (_) {
    return null;
  }
}

extension AssistantSessionMapper on AssistantSessionData? {
  AssistantSession toDomain() {
    return AssistantSession(
      sessionId: this?.sessionId.orEmpty() ?? '',
      expiresAt: parseIsoDateSafe(this?.expiresAt),
    );
  }
}

extension PendingActionMapper on PendingActionData? {
  AssistantPendingAction? toDomain() {
    if (this == null) return null;
    final String actionId = this?.actionId.orEmpty() ?? '';
    if (actionId.isEmpty) return null;

    return AssistantPendingAction(
      actionId: actionId,
      intent: this?.intent.orEmpty() ?? '',
      summary: this?.summary.orEmpty() ?? '',
      expiresAt: parseIsoDateSafe(this?.expiresAt),
    );
  }
}

extension AssistantResponseMapper on AssistantResponseData? {
  AssistantReply toDomain() {
    final AssistantReplyType parsedType = AssistantReplyType.fromString(
      this?.type,
    );
    // خطوات فريق الوكلاء (اختيارية) بتتحمل جوه الـ payload بمفتاح محجوز
    // عشان شكل AssistantReply ما يتغيرش — extractAgentSteps بتقراها.
    final List<AgentStep> steps = (this?.steps ?? const <AssistantStepData>[])
        .map(
          (AssistantStepData s) => AgentStep(
            title: s.title.orEmpty(),
            agent: s.agent.orEmpty(),
            status: AgentStepStatus.fromString(s.status),
          ),
        )
        .where((AgentStep s) => s.title.isNotEmpty)
        .toList();
    Object? payload = this?.data;
    if (steps.isNotEmpty) {
      final Map<String, dynamic> merged = <String, dynamic>{
        if (payload is Map)
          ...payload.map(
            (Object? k, Object? v) =>
                MapEntry<String, dynamic>(k.toString(), v),
          ),
        kAgentStepsPayloadKey:
            steps.map((AgentStep s) => s.toJson()).toList(),
      };
      payload = merged;
    }
    return AssistantReply(
      sessionId: this?.sessionId.orEmpty() ?? '',
      sessionReset: this?.sessionReset.orFalse() ?? false,
      type: parsedType,
      message: this?.message.orEmpty() ?? '',
      payload: payload,
      options: (this?.options ?? const <String>[])
          .where((String o) => o.trim().isNotEmpty)
          .toList(),
      pendingAction: this?.pendingAction.toDomain(),
    );
  }
}
