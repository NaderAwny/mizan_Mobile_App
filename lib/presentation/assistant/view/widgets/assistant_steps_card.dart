import 'package:flutter/material.dart';
import 'package:mizan/presentation/assistant/ux/assistant_steps.dart';
import 'package:mizan/presentation/resources/color_manager.dart';

/// خطة خطوات «يا ميزان»: كل خطوة وحالتها، والسؤال عن الناقص إن وجد.
/// الرد كتابة فقط دائمًا؛ التأكيد/الإلغاء من كارت التأكيد الموجود.
class AssistantStepsCard extends StatelessWidget {
  final AssistantPlan plan;

  const AssistantStepsCard({super.key, required this.plan});

  @override
  Widget build(BuildContext context) {
    if (plan.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ColorManager.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorManager.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (plan.steps.isNotEmpty) ...<Widget>[
            const Text(
              'خطوات التنفيذ',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: ColorManager.textPrimary,
              ),
            ),
            const SizedBox(height: 10),
            for (int i = 0; i < plan.steps.length; i++)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i == plan.steps.length - 1 ? 0 : 10,
                ),
                child: _stepRow(i + 1, plan.steps[i]),
              ),
          ],
          if (plan.missingQuestion.isNotEmpty) ...<Widget>[
            if (plan.steps.isNotEmpty) const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: ColorManager.lightSecondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Icon(
                    Icons.help_outline,
                    size: 19,
                    color: ColorManager.darkSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'ناقصني معلومة عشان أكمل: ${plan.missingQuestion}',
                      style: const TextStyle(
                        height: 1.6,
                        fontWeight: FontWeight.w700,
                        color: ColorManager.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _stepRow(int index, AssistantStep step) {
    final (IconData icon, Color color) = switch (step.status) {
      'done' || 'completed' || 'success' => (
          Icons.check_circle,
          ColorManager.brandGreen,
        ),
      'running' || 'in_progress' || 'executing' => (
          Icons.autorenew,
          ColorManager.primary,
        ),
      'waiting_input' || 'needs_input' || 'question' => (
          Icons.help_outline,
          ColorManager.darkSecondary,
        ),
      'waiting_confirmation' || 'needs_confirmation' || 'confirmation' => (
          Icons.how_to_reg_outlined,
          ColorManager.darkSecondary,
        ),
      'failed' || 'error' => (Icons.error_outline, ColorManager.error),
      'skipped' || 'cancelled' => (
          Icons.remove_circle_outline,
          ColorManager.textTertiary,
        ),
      _ => (Icons.radio_button_unchecked, ColorManager.textTertiary),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '$index. ${step.title}',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  height: 1.5,
                  color: ColorManager.textPrimary,
                ),
              ),
              if (step.detail.isNotEmpty)
                Text(
                  step.detail,
                  style: const TextStyle(
                    color: ColorManager.textSecondary,
                    height: 1.5,
                    fontSize: 13,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(99),
          ),
          child: Text(
            step.statusLabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}
