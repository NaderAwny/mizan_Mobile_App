/// خطوات خطة «يا ميزان» متعددة الطلبات، كما ترجع من السيرفر داخل payload
/// (steps/plan) أو كحقول عليا. التحليل مرن ولا يكسر الردود القديمة:
/// لو مفيش خطوات، القائمة فاضية والواجهة تعرض الرد زي ما هو.

class AssistantStep {
  final String title;
  final String detail;

  /// done | running | pending | waiting_input | waiting_confirmation | failed
  final String status;

  const AssistantStep({
    required this.title,
    this.detail = '',
    this.status = 'pending',
  });

  String get statusLabel {
    switch (status) {
      case 'done':
      case 'completed':
      case 'success':
        return 'خلصت';
      case 'running':
      case 'in_progress':
      case 'executing':
        return 'شغالة دلوقتي';
      case 'waiting_input':
      case 'needs_input':
      case 'question':
        return 'مستنية ردك';
      case 'waiting_confirmation':
      case 'needs_confirmation':
      case 'confirmation':
        return 'مستنية تأكيدك';
      case 'failed':
      case 'error':
        return 'وقفت';
      case 'skipped':
      case 'cancelled':
        return 'اتلغت';
      default:
        return 'لسه';
    }
  }
}

class AssistantPlan {
  final List<AssistantStep> steps;
  final String missingQuestion;

  const AssistantPlan({this.steps = const <AssistantStep>[], this.missingQuestion = ''});

  bool get isEmpty => steps.isEmpty && missingQuestion.isEmpty;

  static AssistantPlan parse(dynamic payload) {
    if (payload is! Map) return const AssistantPlan();
    final Map<String, dynamic> map = Map<String, dynamic>.from(payload);
    dynamic rawSteps = map['steps'] ?? map['planSteps'] ?? map['plan'];
    if (rawSteps is Map) {
      rawSteps = rawSteps['steps'] ?? rawSteps['items'];
    }
    final List<AssistantStep> steps = <AssistantStep>[];
    if (rawSteps is List) {
      for (final dynamic item in rawSteps) {
        if (item is String && item.trim().isNotEmpty) {
          steps.add(AssistantStep(title: item.trim()));
        } else if (item is Map) {
          final Map<String, dynamic> m = Map<String, dynamic>.from(item);
          final String title =
              (m['title'] ?? m['label'] ?? m['name'] ?? m['summary'] ?? m['action'] ?? '')
                  .toString()
                  .trim();
          if (title.isEmpty) continue;
          steps.add(
            AssistantStep(
              title: title,
              detail: (m['detail'] ?? m['description'] ?? m['message'] ?? '')
                  .toString()
                  .trim(),
              status: (m['status'] ?? m['state'] ?? 'pending')
                  .toString()
                  .trim()
                  .toLowerCase(),
            ),
          );
        }
      }
    }
    final String missing =
        (map['missingQuestion'] ??
                map['question'] ??
                map['missingFieldQuestion'] ??
                map['needsInput'] ??
                '')
            .toString()
            .trim();
    return AssistantPlan(steps: steps, missingQuestion: missing);
  }
}
