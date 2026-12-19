import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/presentation/live_execution/live_execution_cubit.dart';
import 'package:mizan/presentation/live_execution/live_execution_logic.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';

/// طبقة العرض الحي فوق الشاشات الحقيقية: تشيك ليست الخطوات + محاكاة
/// الإدخال + إيقاف/تعديل + بوابة تأكيد. مرسومة فوق الـ router من
/// MaterialApp.builder فمش بتكسر أي تنقل موجود.
class LiveExecutionOverlay extends StatelessWidget {
  final Widget child;

  const LiveExecutionOverlay({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    if (!getIt.isRegistered<LiveExecutionCubit>()) return child;
    return BlocProvider<LiveExecutionCubit>.value(
      value: getIt<LiveExecutionCubit>(),
      child: Stack(
        children: <Widget>[
          child,
          BlocBuilder<LiveExecutionCubit, LiveExecutionState>(
            buildWhen: (LiveExecutionState p, LiveExecutionState c) => p != c,
            builder: (BuildContext context, LiveExecutionState state) {
              if (!state.visible) return const SizedBox.shrink();
              return Positioned.fill(
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: SafeArea(
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: _LiveCard(state: state),
                  ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _LiveCard extends StatelessWidget {
  final LiveExecutionState state;

  const _LiveCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    final LiveExecutionCubit cubit = context.read<LiveExecutionCubit>();
    final LiveExecutionMachine machine = state.machine;
    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.62,
        ),
        decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: p.border),
          boxShadow: <BoxShadow>[
            BoxShadow(color: p.shadow, blurRadius: 18),
          ],
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(Icons.smart_toy_rounded,
                      color: p.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      AppStrings.raasLiveTitle,
                      style: getBoldStyle(
                        color: p.textPrimary,
                        fontSize: FontSize.s16,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    tooltip: AppStrings.raasLiveDismiss,
                    onPressed: cubit.dismiss,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final LiveStep step in machine.steps)
                _StepRow(step: step),
              if (state.typedLabel.isNotEmpty) ...<Widget>[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: p.surfaceVariant,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: p.primary),
                  ),
                  child: Row(
                    children: <Widget>[
                      Text(
                        '${state.typedLabel}: ',
                        style: getSemiBoldStyle(
                          color: p.textSecondary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          state.typedText.isEmpty ? '…' : state.typedText,
                          style: getBoldStyle(
                            color: p.textPrimary,
                            fontSize: FontSize.s16,
                          ),
                        ),
                      ),
                      Icon(Icons.keyboard_rounded,
                          color: p.primary, size: 18),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 14),
              if (machine.paused)
                _EditFields(state: state)
              else if (machine.awaitingConfirmation) ...<Widget>[
                Text(
                  AppStrings.raasLiveConfirmHint,
                  style: getRegularStyle(
                    color: p.textSecondary,
                    fontSize: FontSize.s14,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: FilledButton(
                        onPressed: cubit.confirmFinancial,
                        child: const Text(AppStrings.raasLiveConfirm),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: cubit.cancelAll,
                        child: const Text(AppStrings.raasLiveCancelAction),
                      ),
                    ),
                  ],
                ),
              ] else
                Row(
                  children: <Widget>[
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: cubit.pause,
                        icon: const Icon(Icons.pause_circle_outline_rounded),
                        label: const Text(AppStrings.raasLivePauseEdit),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextButton(
                        onPressed: cubit.cancelAll,
                        child: const Text(AppStrings.raasLiveCancelAction),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  final LiveStep step;

  const _StepRow({required this.step});

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    final (IconData icon, Color color) = switch (step.status) {
      LiveStepStatus.done => (Icons.check_circle_rounded, p.success),
      LiveStepStatus.running => (Icons.autorenew_rounded, p.primary),
      LiveStepStatus.paused => (Icons.pause_circle_rounded, p.warning),
      LiveStepStatus.failed => (Icons.error_rounded, p.error),
      LiveStepStatus.pending =>
        (Icons.radio_button_unchecked_rounded, p.textTertiary),
    };
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: <Widget>[
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              step.title,
              style: getMediumStyle(
                color: step.status == LiveStepStatus.pending
                    ? p.textTertiary
                    : p.textPrimary,
                fontSize: FontSize.s14,
              ),
            ),
          ),
          if (step.agent.isNotEmpty)
            Chip(
              label: Text(step.agent),
              visualDensity: VisualDensity.compact,
              backgroundColor: p.primaryContainer,
              side: BorderSide.none,
            ),
        ],
      ),
    );
  }
}

class _EditFields extends StatefulWidget {
  final LiveExecutionState state;

  const _EditFields({required this.state});

  @override
  State<_EditFields> createState() => _EditFieldsState();
}

class _EditFieldsState extends State<_EditFields> {
  late final TextEditingController _nameController;
  late final TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.state.draft.customerName);
    _amountController = TextEditingController(
      text: widget.state.draft.amount?.round().toString() ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLiveCustomerName,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _amountController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLiveAmount,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () {
            context.read<LiveExecutionCubit>().resume(
                  editedDraft: widget.state.draft.copyWith(
                    customerName: _nameController.text.trim(),
                    amount: double.tryParse(_amountController.text.trim()),
                  ),
                );
          },
          icon: const Icon(Icons.play_arrow_rounded),
          label: const Text(AppStrings.raasLiveResume),
        ),
      ],
    );
  }
}
