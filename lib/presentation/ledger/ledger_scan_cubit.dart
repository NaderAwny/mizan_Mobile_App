import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/data/request/contact_request/contact_request.dart';
import 'package:mizan/data/request/transaction_request/transaction_request.dart';
import 'package:mizan/domain/model/contact_model/contact_model.dart';
import 'package:mizan/domain/model/raas/egyptian_phone.dart';
import 'package:mizan/domain/model/raas/ledger_scan.dart';
import 'package:mizan/domain/use_case/contact/create_contact_use_case.dart';
import 'package:mizan/domain/use_case/contact/get_contacts_use_case.dart';
import 'package:mizan/domain/use_case/raas/get_team_overview_use_case.dart';
import 'package:mizan/domain/use_case/transaction/create_transaction_use_case.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer.dart';
import 'package:mizan/presentation/common/state_renderer/state_renderer_impl.dart';
import 'package:mizan/presentation/resources/strings_manager.dart';

enum LedgerPhase { idle, scanning, review, registering, done }

class LedgerScanState {
  final LedgerPhase phase;
  final List<LedgerLine> lines;
  final bool reviewConfirmed;
  final List<LedgerLineResult> results;
  final String? errorMessage;

  const LedgerScanState({
    this.phase = LedgerPhase.idle,
    this.lines = const <LedgerLine>[],
    this.reviewConfirmed = false,
    this.results = const <LedgerLineResult>[],
    this.errorMessage,
  });

  bool get canRegister => canRegisterLedger(
        lines: lines,
        reviewConfirmed: reviewConfirmed,
        isRegistering: phase == LedgerPhase.registering,
      );

  LedgerScanState copyWith({
    LedgerPhase? phase,
    List<LedgerLine>? lines,
    bool? reviewConfirmed,
    List<LedgerLineResult>? results,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LedgerScanState(
      phase: phase ?? this.phase,
      lines: lines ?? this.lines,
      reviewConfirmed: reviewConfirmed ?? this.reviewConfirmed,
      results: results ?? this.results,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

/// الدفتر اللي بيتصوّر: قراءة ← مراجعة وتصحيح ← تأكيد صريح ← تسجيل
/// بمسارات العملاء/المعاملات الحالية، مع تقرير نجاح/فشل لكل سطر.
/// مفيش أي تسجيل تلقائي بعد القراءة.
class LedgerScanCubit extends Cubit<LedgerScanState> {
  final ScanLedgerUseCase _scanLedgerUseCase;
  final GetContactsUseCase _getContactsUseCase;
  final CreateContactUseCase _createContactUseCase;
  final CreateTransactionUseCase _createTransactionUseCase;
  final DataRefreshManager? _dataRefreshManager;

  LedgerScanCubit(
    this._scanLedgerUseCase,
    this._getContactsUseCase,
    this._createContactUseCase,
    this._createTransactionUseCase, [
    this._dataRefreshManager,
  ]) : super(const LedgerScanState());

  FlowState get flowState => switch (state.phase) {
        LedgerPhase.scanning || LedgerPhase.registering => const LoadingState(
            stateRendererType: StateRendererType.popupLoadingState,
          ),
        _ => const ContentState(),
      };

  Future<void> scan(File image) async {
    emit(
      state.copyWith(
        phase: LedgerPhase.scanning,
        results: const <LedgerLineResult>[],
        reviewConfirmed: false,
        clearError: true,
      ),
    );
    final result = await _scanLedgerUseCase.execute(image);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            phase: LedgerPhase.idle,
            errorMessage: failure.message,
          ),
        );
      },
      (List<LedgerLine> lines) {
        emit(
          state.copyWith(
            phase: LedgerPhase.review,
            lines: lines,
            reviewConfirmed: false,
            errorMessage: lines.isEmpty ? AppStrings.raasLedgerNoLines : null,
            clearError: lines.isNotEmpty,
          ),
        );
      },
    );
  }

  void updateLine(LedgerLine updated) {
    emit(
      state.copyWith(
        lines: state.lines
            .map((LedgerLine l) => l.id == updated.id ? updated : l)
            .toList(growable: false),
        // أي تعديل بعد التأكيد يلغي التأكيد — لازم يراجع تاني.
        reviewConfirmed: false,
      ),
    );
  }

  void deleteLine(String id) {
    emit(
      state.copyWith(
        lines: state.lines
            .where((LedgerLine l) => l.id != id)
            .toList(growable: false),
        reviewConfirmed: false,
      ),
    );
  }

  void setReviewConfirmed(bool confirmed) {
    emit(state.copyWith(reviewConfirmed: confirmed));
  }

  void reset() => emit(const LedgerScanState());

  /// «سجّل الكل» — مقفول لحد تأكيد المراجعة (canRegister).
  Future<void> registerAll() async {
    if (!state.canRegister) return;
    emit(state.copyWith(phase: LedgerPhase.registering));
    final List<LedgerLineResult> results = <LedgerLineResult>[];
    for (final LedgerLine line in state.lines) {
      results.add(await _registerLine(line));
      emit(state.copyWith(results: List<LedgerLineResult>.from(results)));
    }
    emit(state.copyWith(phase: LedgerPhase.done, results: results));
    // الهوم والقوائم والإحصائيات والأقساط يتحدثوا لحظياً بعد التسجيل.
    if (results.any((LedgerLineResult r) => r.success)) {
      _dataRefreshManager?.notifyAllChanged();
    }
  }

  Future<LedgerLineResult> _registerLine(LedgerLine line) async {
    try {
      final String? contactId = await _resolveContactId(line);
      final DateTime due = line.dueDate ??
          DateTime.now().add(const Duration(days: 30));
      final CreateTransactionRequest request = CreateTransactionRequest(
        contactId: contactId,
        partyName: contactId == null ? line.customerName.trim() : null,
        type: line.operationType.apiValue,
        amount: line.effectiveAmount,
        paymentMethod: 'Installments',
        transactionDate: DateTime.now().toIso8601String(),
        noteText: line.note.isEmpty
            ? AppStrings.raasLedgerNote
            : '${AppStrings.raasLedgerNote} — ${line.note}',
        isInstallment: true,
        installmentPlanMode: 'Automatic',
        installmentCount:
            line.installmentsCount <= 0 ? 1 : line.installmentsCount,
        frequency: 'Monthly',
        firstInstallmentDate: due.toIso8601String(),
      );
      final result = await _createTransactionUseCase.execute(request);
      return result.fold(
        (failure) => LedgerLineResult(
          lineId: line.id,
          customerName: line.customerName,
          success: false,
          message: failure.message,
        ),
        (_) => LedgerLineResult(
          lineId: line.id,
          customerName: line.customerName,
          success: true,
          message: AppStrings.raasLedgerLineDone,
        ),
      );
    } catch (e) {
      return LedgerLineResult(
        lineId: line.id,
        customerName: line.customerName,
        success: false,
        message: e.toString(),
      );
    }
  }

  /// عميل موجود (بالتليفون أو الاسم بالظبط) يتربط بيه، ولو مش موجود
  /// ومعانا تليفونه نعمله عميل جديد؛ من غير تليفون المعاملة بتتسجل
  /// باسم الطرف بس.
  Future<String?> _resolveContactId(LedgerLine line) async {
    final String phone = normalizeEgyptianPhone(line.phoneNumber);
    final String search = phone.isNotEmpty ? phone : line.customerName;
    final existing = await _getContactsUseCase.execute(
      GetContactsRequest(page: 1, pageSize: 20, search: search),
    );
    String? foundId;
    existing.fold((_) {}, (ContactsPage page) {
      for (final Contact contact in page.items) {
        final bool samePhone = phone.isNotEmpty &&
            normalizeEgyptianPhone(contact.phoneNumber) == phone;
        final bool sameName =
            contact.name.trim() == line.customerName.trim();
        if (samePhone || sameName) {
          foundId = contact.id;
          break;
        }
      }
    });
    if (foundId != null && foundId!.isNotEmpty) return foundId;

    if (phone.isEmpty) return null;
    final created = await _createContactUseCase.execute(
      CreateContactRequest(
        line.customerName.trim(),
        phone,
        AppStrings.raasLedgerNote,
        false,
        '',
      ),
    );
    return created.fold((_) => null, (Contact c) => c.id.isEmpty ? null : c.id);
  }
}
