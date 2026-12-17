import 'package:freezed_annotation/freezed_annotation.dart';

part 'assistant_model.freezed.dart';

enum AssistantReplyType {
  answer,
  question,
  clarification,
  confirmation,
  success,
  cancelled,
  error,
  unknown;

  static AssistantReplyType fromString(String? rawType) {
    if (rawType == null) return AssistantReplyType.unknown;
    final String clean = rawType.trim().toLowerCase();
    for (final AssistantReplyType value in AssistantReplyType.values) {
      if (value.name.toLowerCase() == clean) {
        return value;
      }
    }
    return AssistantReplyType.unknown;
  }
}

@freezed
abstract class AssistantSession with _$AssistantSession {
  const factory AssistantSession({
    @Default('') String sessionId,
    DateTime? expiresAt,
  }) = _AssistantSession;
}

@freezed
abstract class AssistantPendingAction with _$AssistantPendingAction {
  const AssistantPendingAction._();

  const factory AssistantPendingAction({
    @Default('') String actionId,
    @Default('') String intent,
    @Default('') String summary,
    DateTime? expiresAt,
  }) = _AssistantPendingAction;

  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }
}

@freezed
abstract class AssistantReply with _$AssistantReply {
  const factory AssistantReply({
    @Default('') String sessionId,
    @Default(false) bool sessionReset,
    @Default(AssistantReplyType.answer) AssistantReplyType type,
    @Default('') String message,
    String? spokenText,
    Object? payload,
    @Default(<String>[]) List<String> options,
    AssistantPendingAction? pendingAction,
  }) = _AssistantReply;
}

enum ChatSender { user, assistant }

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String id,
    required ChatSender sender,
    required String text,
    String? spokenText,
    @Default(AssistantReplyType.answer) AssistantReplyType type,
    Object? payload,
    @Default(<String>[]) List<String> options,
    AssistantPendingAction? pendingAction,
    required DateTime timestamp,
    @Default(false) bool isFailed,
  }) = _ChatMessage;
}
