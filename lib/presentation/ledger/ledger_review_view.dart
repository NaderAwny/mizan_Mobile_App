import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mizan/app/di/di.dart';
import 'package:mizan/domain/model/raas/ledger_scan.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';
import 'package:mizan/presentation/common/widgets/scrollable_sheet.dart';
import 'package:mizan/presentation/ledger/ledger_scan_cubit.dart';
import 'package:mizan/presentation/resources/font_manager.dart';
import 'package:mizan/presentation/resources/mizan_palette.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';
import 'package:mizan/presentation/resources/styles_manager.dart';

/// الدفتر اللي بيتصوّر: صوّر/اختار صورة ← جدول «راجع وصحّح» ← أكّد
/// المراجعة ← «سجّل الكل». الناقص والمشكوك فيه مميز ولازم يتكمّل،
/// ومفيش تسجيل تلقائي في أي مرحلة.
class LedgerReviewView extends StatelessWidget {
  const LedgerReviewView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LedgerScanCubit>(
      create: (_) => getIt<LedgerScanCubit>(),
      child: const _LedgerScreen(),
    );
  }
}

class _LedgerScreen extends StatelessWidget {
  const _LedgerScreen();

  Future<void> _pick(BuildContext context, ImageSource source) async {
    final LedgerScanCubit cubit = context.read<LedgerScanCubit>();
    final XFile? picked = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 2000,
    );
    if (picked == null) return;
    await cubit.scan(File(picked.path));
  }

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Scaffold(
      backgroundColor: p.background,
      appBar: AppBar(
        backgroundColor: p.background,
        elevation: 0,
        title: Text(
          AppStrings.raasLedgerTitle,
          style: getBoldStyle(color: p.textPrimary, fontSize: FontSize.s18),
        ),
      ),
      body: BlocBuilder<LedgerScanCubit, LedgerScanState>(
        buildWhen: (LedgerScanState prev, LedgerScanState curr) =>
            prev.phase != curr.phase ||
            prev.lines != curr.lines ||
            prev.reviewConfirmed != curr.reviewConfirmed ||
            prev.results != curr.results ||
            prev.errorMessage != curr.errorMessage,
        builder: (BuildContext context, LedgerScanState state) {
          final int invalidCount = invalidLedgerCount(state.lines);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: <Widget>[
              Text(
                AppStrings.raasLedgerHint,
                style: getRegularStyle(
                  color: p.textSecondary,
                  fontSize: FontSize.s14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: state.phase == LedgerPhase.scanning
                          ? null
                          : () => _pick(context, ImageSource.camera),
                      icon: const Icon(Icons.photo_camera_rounded),
                      label: const Text(AppStrings.raasLedgerCamera),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: state.phase == LedgerPhase.scanning
                          ? null
                          : () => _pick(context, ImageSource.gallery),
                      icon: const Icon(Icons.photo_library_rounded),
                      label: const Text(AppStrings.raasLedgerGallery),
                    ),
                  ),
                ],
              ),
              if (state.phase == LedgerPhase.scanning) ...<Widget>[
                const SizedBox(height: 20),
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    AppStrings.raasLedgerScanning,
                    style: getMediumStyle(
                      color: p.textSecondary,
                      fontSize: FontSize.s14,
                    ),
                  ),
                ),
              ],
              if (state.errorMessage != null) ...<Widget>[
                const SizedBox(height: 14),
                _Banner(
                  text: state.errorMessage!,
                  color: p.error,
                  background: p.errorContainer,
                ),
              ],
              if (state.lines.isNotEmpty) ...<Widget>[
                const SizedBox(height: 18),
                Text(
                  AppStrings.raasLedgerReviewTitle,
                  style: getBoldStyle(
                    color: p.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppStrings.raasLedgerReviewSummary(
                    state.lines.length,
                    reportValueText(ledgerTotal(state.lines)),
                    lowConfidenceCount(state.lines),
                  ),
                  style: getRegularStyle(
                    color: p.textSecondary,
                    fontSize: FontSize.s14,
                  ),
                ),
                if (invalidCount > 0) ...<Widget>[
                  const SizedBox(height: 10),
                  _Banner(
                    text:
                        '${AppStrings.raasLedgerInvalidSummary(invalidCount)} '
                        '${AppStrings.raasLedgerCompleteFirst}',
                    color: p.textPrimary,
                    background: p.warningContainer,
                  ),
                ],
                const SizedBox(height: 12),
                for (final LedgerLine line in state.lines)
                  _LineTableCard(
                    key: ValueKey<String>(line.id),
                    line: line,
                    editable: state.phase == LedgerPhase.review,
                  ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text(AppStrings.raasLedgerConfirmReview),
                  value: state.reviewConfirmed,
                  onChanged: state.phase == LedgerPhase.review
                      ? (bool? v) => context
                          .read<LedgerScanCubit>()
                          .setReviewConfirmed(v ?? false)
                      : null,
                ),
                FilledButton.icon(
                  onPressed: state.canRegister
                      ? context.read<LedgerScanCubit>().registerAll
                      : null,
                  icon: const Icon(Icons.save_rounded),
                  label: Text(
                    state.phase == LedgerPhase.registering
                        ? AppStrings.raasLedgerRegistering
                        : AppStrings.raasLedgerRegisterAll,
                  ),
                ),
                if (state.phase == LedgerPhase.review &&
                    !state.canRegister) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(
                    invalidCount > 0
                        ? AppStrings.raasLedgerCompleteFirst
                        : AppStrings.raasLedgerRegisterLocked,
                    style: getRegularStyle(
                      color: p.textTertiary,
                      fontSize: FontSize.s12,
                      height: 1.5,
                    ),
                  ),
                ],
              ],
              if (state.results.isNotEmpty) ...<Widget>[
                const SizedBox(height: 18),
                Text(
                  AppStrings.raasLedgerResultsTitle,
                  style: getBoldStyle(
                    color: p.textPrimary,
                    fontSize: FontSize.s16,
                  ),
                ),
                const SizedBox(height: 8),
                for (final LedgerLineResult result in state.results)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      result.success
                          ? Icons.check_circle_rounded
                          : Icons.error_rounded,
                      color: result.success ? p.success : p.error,
                    ),
                    title: Text(result.customerName),
                    subtitle: Text(result.message),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _Banner extends StatelessWidget {
  final String text;
  final Color color;
  final Color background;

  const _Banner({
    required this.text,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: p.border),
      ),
      child: Text(
        text,
        style: getMediumStyle(
          color: color,
          fontSize: FontSize.s14,
          height: 1.5,
        ),
      ),
    );
  }
}

String _formatDate(DateTime date) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(date.day)}/${two(date.month)}/${date.year}';
}

/// سطر دفتر واحد في صورة جدول أنيق: عميل، عملية ونوعها، تليفون،
/// مبلغ، أقساط/استحقاق — والخلية الناقصة/المشكوك فيها مميزة.
class _LineTableCard extends StatelessWidget {
  final LedgerLine line;
  final bool editable;

  const _LineTableCard({
    super.key,
    required this.line,
    required this.editable,
  });

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    final List<LedgerIssue> issues = line.issues;
    final bool hasIssue = issues.isNotEmpty;
    final Color borderColor = hasIssue
        ? p.error
        : line.isLowConfidence
            ? p.warning
            : p.border;
    return Card(
      color: p.surface,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: hasIssue ? 1.4 : 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: p.primaryContainer,
                  child: Icon(Icons.person_rounded, color: p.primary),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    line.customerName.isEmpty
                        ? AppStrings.raasLedgerNoName
                        : line.customerName,
                    style: getBoldStyle(
                      color: line.customerName.isEmpty
                          ? p.error
                          : p.textPrimary,
                      fontSize: FontSize.s16,
                    ),
                  ),
                ),
                if (editable) ...<Widget>[
                  IconButton(
                    icon: const Icon(Icons.edit_rounded),
                    tooltip: AppStrings.raasLedgerEdit,
                    onPressed: () => _edit(context),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline_rounded),
                    tooltip: AppStrings.raasLedgerDelete,
                    onPressed: () =>
                        context.read<LedgerScanCubit>().deleteLine(line.id),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 12),
            _TableRow(
              label: AppStrings.raasLedgerColOperation,
              value: line.operationType.label,
              missing: line.operationType == LedgerOperationType.unknown,
            ),
            _TableRow(
              label: AppStrings.raasLedgerColPhone,
              value: line.hasPhone
                  ? line.phoneNumber
                  : AppStrings.raasLedgerNoPhone,
              missing: (line.followUpEnabled && !line.hasPhone) ||
                  (line.hasPhone && !line.phoneIsValid),
              hint: line.followUpEnabled
                  ? AppStrings.raasLedgerFollowUpOn
                  : AppStrings.raasLedgerNoFollowUp,
            ),
            _TableRow(
              label: AppStrings.raasLedgerColAmount,
              value:
                  '${reportValueText(line.effectiveAmount)} ${AppStrings.currencyEgp}',
              missing: line.effectiveAmount <= 0,
            ),
            _TableRow(
              label: AppStrings.raasLedgerColInstallments,
              value: <String>[
                AppStrings.raasLedgerInstallments(line.installmentsCount),
                if (line.dueDate != null)
                  '${AppStrings.raasLedgerDueOn} ${_formatDate(line.dueDate!)}',
                if (line.isOverdue) AppStrings.raasLedgerOverdue,
              ].join(' • '),
              missing: line.installmentsCount < 1,
              isLast: true,
            ),
            if (line.isLowConfidence) ...<Widget>[
              const SizedBox(height: 10),
              _Banner(
                text: AppStrings.raasLedgerLowConfidence(
                  (line.confidence * 100).round(),
                ),
                color: p.textPrimary,
                background: p.warningContainer,
              ),
            ],
            if (hasIssue) ...<Widget>[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: p.errorContainer,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: p.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    for (final LedgerIssue issue in issues)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Icon(
                              Icons.error_outline_rounded,
                              size: 16,
                              color: p.error,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                issue.message,
                                style: getMediumStyle(
                                  color: p.textPrimary,
                                  fontSize: FontSize.s12,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _edit(BuildContext context) {
    final LedgerScanCubit cubit = context.read<LedgerScanCubit>();
    showMizanSheet<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return _LineEditForm(
          line: line,
          onSave: (LedgerLine updated) {
            cubit.updateLine(updated);
            Navigator.of(sheetContext).pop();
          },
        );
      },
    );
  }
}

class _TableRow extends StatelessWidget {
  final String label;
  final String value;
  final bool missing;
  final String? hint;
  final bool isLast;

  const _TableRow({
    required this.label,
    required this.value,
    this.missing = false,
    this.hint,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: missing ? p.errorContainer : p.surfaceVariant,
        border: Border(
          bottom: isLast
              ? BorderSide.none
              : BorderSide(color: p.border),
        ),
      ),
      child: Row(
        children: <Widget>[
          SizedBox(
            width: 118,
            child: Text(
              label,
              style: getMediumStyle(
                color: p.textSecondary,
                fontSize: FontSize.s12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              missing ? '$value — ${AppStrings.raasLedgerMissingCell}' : value,
              style: getSemiBoldStyle(
                color: missing ? p.error : p.textPrimary,
                fontSize: FontSize.s14,
              ),
            ),
          ),
          if (hint != null)
            Text(
              hint!,
              style: getRegularStyle(
                color: p.textTertiary,
                fontSize: FontSize.s12,
              ),
            ),
        ],
      ),
    );
  }
}

class _LineEditForm extends StatefulWidget {
  final LedgerLine line;
  final void Function(LedgerLine updated) onSave;

  const _LineEditForm({required this.line, required this.onSave});

  @override
  State<_LineEditForm> createState() => _LineEditFormState();
}

class _LineEditFormState extends State<_LineEditForm> {
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _amount;
  late final TextEditingController _count;
  late final TextEditingController _note;
  late LedgerOperationType _type;
  late bool _followUp;
  DateTime? _dueDate;
  List<LedgerIssue> _issues = const <LedgerIssue>[];

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.line.customerName);
    _phone = TextEditingController(text: widget.line.phoneNumber);
    _amount = TextEditingController(
      text: widget.line.effectiveAmount > 0
          ? widget.line.effectiveAmount.round().toString()
          : '',
    );
    _count =
        TextEditingController(text: widget.line.installmentsCount.toString());
    _note = TextEditingController(text: widget.line.note);
    _type = widget.line.operationType;
    _followUp = widget.line.followUpEnabled;
    _dueDate = widget.line.dueDate;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _amount.dispose();
    _count.dispose();
    _note.dispose();
    super.dispose();
  }

  LedgerLine _candidate() {
    return widget.line.copyWith(
      customerName: _name.text.trim(),
      phoneNumber: _phone.text.trim(),
      operationType: _type,
      amount: parseLedgerNumber(_amount.text) ?? 0,
      installmentsCount:
          parseLedgerNumber(_count.text)?.round() ?? 0,
      note: _note.text.trim(),
      followUpEnabled: _followUp,
      dueDate: _dueDate,
      clearDueDate: _dueDate == null,
    );
  }

  void _save() {
    final LedgerLine candidate = _candidate();
    // تحقق صارم: السطر الناقص ما يتحفظش كأنه سليم — صاحب المحل
    // يشوف اللي ناقص بالظبط ويكمّله.
    if (!candidate.isValid) {
      setState(() => _issues = candidate.issues);
      return;
    }
    widget.onSave(candidate);
  }

  @override
  Widget build(BuildContext context) {
    final MizanPalette p = context.mizan;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          AppStrings.raasLedgerEditTitle,
          style: getBoldStyle(color: p.textPrimary, fontSize: FontSize.s18),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _name,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLiveCustomerName,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<LedgerOperationType>(
          initialValue: _type,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLedgerTypeLabel,
            hintText: AppStrings.raasLedgerTypeHint,
            border: OutlineInputBorder(),
          ),
          items: const <DropdownMenuItem<LedgerOperationType>>[
            DropdownMenuItem<LedgerOperationType>(
              value: LedgerOperationType.unknown,
              child: Text(AppStrings.raasLedgerTypeHint),
            ),
            DropdownMenuItem<LedgerOperationType>(
              value: LedgerOperationType.sale,
              child: Text('بيع بالأجل'),
            ),
            DropdownMenuItem<LedgerOperationType>(
              value: LedgerOperationType.purchase,
              child: Text('شراء بالأجل'),
            ),
          ],
          onChanged: (LedgerOperationType? v) {
            if (v != null) setState(() => _type = v);
          },
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _phone,
          keyboardType: TextInputType.phone,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLedgerPhone,
            border: OutlineInputBorder(),
          ),
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text(AppStrings.raasLedgerFollowUpToggle),
          subtitle: const Text(AppStrings.raasLedgerFollowUpHint),
          value: _followUp,
          onChanged: (bool v) => setState(() => _followUp = v),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: _amount,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: AppStrings.raasLedgerAmount,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _count,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLedgerCount,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () async {
            final DateTime now = DateTime.now();
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: _dueDate ?? now.add(const Duration(days: 30)),
              firstDate: DateTime(now.year - 5),
              lastDate: DateTime(now.year + 10),
            );
            if (picked != null) setState(() => _dueDate = picked);
          },
          icon: const Icon(Icons.event_rounded),
          label: Text(
            _dueDate == null
                ? AppStrings.raasLedgerDueDateLabel
                : '${AppStrings.raasLedgerDueDateLabel}: ${_formatDate(_dueDate!)}',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _note,
          decoration: const InputDecoration(
            labelText: AppStrings.raasLedgerNoteLabel,
            border: OutlineInputBorder(),
          ),
        ),
        if (_issues.isNotEmpty) ...<Widget>[
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: p.errorContainer,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: p.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  AppStrings.raasLedgerFixErrors,
                  style: getBoldStyle(
                    color: p.error,
                    fontSize: FontSize.s14,
                  ),
                ),
                for (final LedgerIssue issue in _issues)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '• ${issue.message}',
                      style: getMediumStyle(
                        color: p.textPrimary,
                        fontSize: FontSize.s12,
                        height: 1.5,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _save,
          child: const Text(AppStrings.raasSave),
        ),
      ],
    );
  }
}
