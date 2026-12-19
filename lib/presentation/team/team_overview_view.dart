import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/app/router/routes.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/common/widgets/scrollable_sheet.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';
import 'package:mizan/presentation/team/team_overview_cubit.dart';

/// شاشة فريق الوكلاء: خمسة وكلاء بحالتهم، التقرير الصباحي، إثبات
/// القيمة الأسبوعي، وتبديل مساعد/طيار آلي مع حدوده.
class TeamOverviewView extends StatelessWidget {
  const TeamOverviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TeamOverviewCubit>(
      create: (_) => getIt<TeamOverviewCubit>()..load(),
      child: const _TeamOverviewScreen(),
    );
  }
}

class _TeamOverviewScreen extends StatelessWidget {
  const _TeamOverviewScreen();

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        backgroundColor: p.background,
        elevation: 0,
        title: Text(
          AppStrings.raasTeamTitle,
          style: getBoldStyle(
            color: p.textPrimary,
            fontSize: FontSize.s18,
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: Icon(Icons.settings_rounded,
                color: p.textPrimary),
            tooltip: AppStrings.raasSettingsTitle,
            onPressed: () => context.push(Routes.raasSettingsRoute),
          ),
        ],
      ),
      body: BlocBuilder<TeamOverviewCubit, TeamOverviewState>(
        buildWhen: (TeamOverviewState prev, TeamOverviewState curr) =>
            prev.overview != curr.overview ||
            prev.mode != curr.mode ||
            prev.limits != curr.limits ||
            prev.flowState.runtimeType != curr.flowState.runtimeType,
        builder: (BuildContext context, TeamOverviewState state) {
          final TeamOverview overview =
              state.overview ?? const TeamOverview();
          return RefreshIndicator(
            onRefresh: context.read<TeamOverviewCubit>().load,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: <Widget>[
                if (state.flowState is LoadingState)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: LinearProgressIndicator(color: p.primary),
                  ),
                if (state.flowState is ErrorState) ...<Widget>[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: p.warningContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      (state.flowState as ErrorState).getMessage(),
                      style: getMediumStyle(
                        color: p.textPrimary,
                        fontSize: FontSize.s14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                _ModeCard(state: state),
                const SizedBox(height: 16),
                Text(
                  AppStrings.raasTeamAgents,
                  style: getBoldStyle(
                    color: p.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                const SizedBox(height: 8),
                for (final AgentInfo agent in overview.fiveAgents)
                  _AgentTile(agent: agent),
                const SizedBox(height: 16),
                _ReportCard(
                  title: AppStrings.raasMorningReport,
                  icon: Icons.wb_sunny_rounded,
                  report: overview.morningReport,
                ),
                const SizedBox(height: 12),
                _ReportCard(
                  title: AppStrings.raasWeeklyValue,
                  icon: Icons.trending_up_rounded,
                  report: overview.weeklyValue,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final TeamOverviewState state;

  const _ModeCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    final TeamOverviewCubit cubit = context.read<TeamOverviewCubit>();
    return Card(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: p.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              AppStrings.raasModeTitle,
              style: getBoldStyle(
                color: p.textPrimary,
                fontSize: FontSize.s16,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              state.mode == TeamMode.assistant
                  ? AppStrings.raasModeAssistantHint
                  : AppStrings.raasModeAutopilotHint,
              style: getRegularStyle(
                color: p.textSecondary,
                fontSize: FontSize.s14,
              ),
            ),
            const SizedBox(height: 12),
            SegmentedButton<TeamMode>(
              segments: const <ButtonSegment<TeamMode>>[
                ButtonSegment<TeamMode>(
                  value: TeamMode.assistant,
                  label: Text(AppStrings.raasModeAssistant),
                  icon: Icon(Icons.support_agent_rounded),
                ),
                ButtonSegment<TeamMode>(
                  value: TeamMode.autopilot,
                  label: Text(AppStrings.raasModeAutopilot),
                  icon: Icon(Icons.rocket_launch_rounded),
                ),
              ],
              selected: <TeamMode>{state.mode},
              onSelectionChanged: (Set<TeamMode> selection) {
                cubit.setMode(selection.first);
              },
            ),
            if (state.mode == TeamMode.autopilot) ...<Widget>[
              const SizedBox(height: 12),
              Text(
                AppStrings.raasLimitsSummary(
                  state.limits.maxPerAction.round(),
                  state.limits.maxPerDay.round(),
                ),
                style: getMediumStyle(
                  color: p.textPrimary,
                  fontSize: FontSize.s14,
                ),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () => _showLimitsSheet(context, state),
                icon: const Icon(Icons.tune_rounded),
                label: const Text(AppStrings.raasLimitsEdit),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showLimitsSheet(BuildContext context, TeamOverviewState state) {
    final TeamOverviewCubit cubit = context.read<TeamOverviewCubit>();
    showMizanSheet<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return _LimitsForm(
          initial: state.limits,
          onSave: (AutopilotLimits limits) {
            cubit.setLimits(limits);
            Navigator.of(sheetContext).pop();
          },
        );
      },
    );
  }
}

class _LimitsForm extends StatefulWidget {
  final AutopilotLimits initial;
  final void Function(AutopilotLimits limits) onSave;

  const _LimitsForm({required this.initial, required this.onSave});

  @override
  State<_LimitsForm> createState() => _LimitsFormState();
}

class _LimitsFormState extends State<_LimitsForm> {
  late final TextEditingController _perAction;
  late final TextEditingController _perDay;
  late bool _confirmAbove;

  @override
  void initState() {
    super.initState();
    _perAction = TextEditingController(
      text: widget.initial.maxPerAction.round().toString(),
    );
    _perDay = TextEditingController(
      text: widget.initial.maxPerDay.round().toString(),
    );
    _confirmAbove = widget.initial.confirmAboveLimit;
  }

  @override
  void dispose() {
    _perAction.dispose();
    _perDay.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          AppStrings.raasLimitsTitle,
          style: getBoldStyle(
            color: p.textPrimary,
            fontSize: FontSize.s18,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          AppStrings.raasLimitsHint,
          style: getRegularStyle(
            color: p.textSecondary,
            fontSize: FontSize.s14,
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _perAction,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLimitPerAction,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _perDay,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLimitPerDay,
            border: OutlineInputBorder(),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text(AppStrings.raasLimitConfirmAbove),
          value: _confirmAbove,
          onChanged: (bool v) => setState(() => _confirmAbove = v),
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () {
            widget.onSave(
              AutopilotLimits(
                maxPerAction:
                    double.tryParse(_perAction.text.trim()) ??
                        widget.initial.maxPerAction,
                maxPerDay:
                    double.tryParse(_perDay.text.trim()) ??
                        widget.initial.maxPerDay,
                confirmAboveLimit: _confirmAbove,
              ),
            );
          },
          child: const Text(AppStrings.raasSave),
        ),
      ],
    );
  }
}

class _AgentTile extends StatelessWidget {
  final AgentInfo agent;

  const _AgentTile({required this.agent});

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    final Color statusColor = agent.isError
        ? p.error
        : agent.isWorking
            ? p.success
            : p.textTertiary;
    final String statusText = agent.isError
        ? AppStrings.raasAgentError
        : agent.isWorking
            ? AppStrings.raasAgentWorking
            : AppStrings.raasAgentIdle;
    return Card(
      color: p.surface,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: p.border),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: p.primaryContainer,
          child: Icon(Icons.smart_toy_rounded, color: statusColor),
        ),
        title: Text(
          agent.name,
          style: getSemiBoldStyle(
            color: p.textPrimary,
            fontSize: FontSize.s14,
          ),
        ),
        subtitle: Text(
          agent.description.isEmpty ? statusText : agent.description,
          style: getRegularStyle(
            color: p.textSecondary,
            fontSize: FontSize.s12,
          ),
        ),
        trailing: Chip(
          label: Text(statusText),
          visualDensity: VisualDensity.compact,
          backgroundColor: statusColor.withValues(alpha: 0.12),
          side: BorderSide.none,
          labelStyle: TextStyle(color: statusColor, fontSize: 12),
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Map<String, dynamic> report;

  const _ReportCard({
    required this.title,
    required this.icon,
    required this.report,
  });

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Card(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: p.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, color: p.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: getBoldStyle(
                    color: p.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (report.isEmpty)
              Text(
                AppStrings.raasReportEmpty,
                style: getRegularStyle(
                  color: p.textSecondary,
                  fontSize: FontSize.s14,
                ),
              )
            else
              for (final MapEntry<String, dynamic> entry in report.entries)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          reportLabel(entry.key),
                          style: getRegularStyle(
                            color: p.textSecondary,
                            fontSize: FontSize.s14,
                          ),
                        ),
                      ),
                      Text(
                        reportValueText(entry.value),
                        style: getSemiBoldStyle(
                          color: p.textPrimary,
                          fontSize: FontSize.s14,
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
