import 'dart:async';
import 'package:injectable/injectable.dart';

/// نطاقات البيانات اللي ممكن تتغير بأي عملية (مساعد، دفتر، إضافة
/// يدوية) ولازم قوائمها تتحدث لحظياً من غير refresh يدوي.
enum DataDomain { transactions, contacts, installments }

/// Broadcasts domain-level data mutation events so active cubits
/// (e.g. Home dashboard, Transactions list, Statistics/Reports,
/// Customers, Installments) refresh immediately without relying on
/// shared singleton cubits.
@lazySingleton
class DataRefreshManager {
  final Map<DataDomain, StreamController<void>> _controllers =
      <DataDomain, StreamController<void>>{
    for (final DataDomain domain in DataDomain.values)
      domain: StreamController<void>.broadcast(),
  };

  Stream<void> onChanged(DataDomain domain) => _controllers[domain]!.stream;

  /// نفس الـ stream بس مع debounce (300ms) عشان دفعة عمليات (تسجيل
  /// دفتر كامل مثلاً) تعمل إعادة جلب واحدة. كل listener ياخد نسخته.
  Stream<void> onChangedDebounced(DataDomain domain) {
    const Duration delay = Duration(milliseconds: 300);
    Timer? timer;
    StreamSubscription<void>? sub;
    late final StreamController<void> controller;
    controller = StreamController<void>(
      onListen: () {
        sub = _controllers[domain]!.stream.listen((_) {
          timer?.cancel();
          timer = Timer(delay, () {
            if (!controller.isClosed) controller.add(null);
          });
        });
      },
      onCancel: () {
        timer?.cancel();
        return sub?.cancel();
      },
    );
    return controller.stream;
  }

  void notifyChanged(DataDomain domain) {
    final StreamController<void> controller = _controllers[domain]!;
    if (!controller.isClosed) controller.add(null);
  }

  /// عملية لمست كل حاجة (مساعد نفّذ، دفتر اتسجل): حدّث الكل.
  void notifyAllChanged() {
    for (final DataDomain domain in DataDomain.values) {
      notifyChanged(domain);
    }
  }

  // ── توافق مع الكود الحالي ──
  Stream<void> get onTransactionsChanged =>
      onChanged(DataDomain.transactions);

  Stream<void> get onTransactionsChangedDebounced =>
      onChangedDebounced(DataDomain.transactions);

  void notifyTransactionsChanged() =>
      notifyChanged(DataDomain.transactions);

  /// معاملة جديدة/معدّلة بتأثر على الأقساط كمان (بيع بالأجل، تحصيل).
  void notifyTransactionAndInstallmentsChanged() {
    notifyChanged(DataDomain.transactions);
    notifyChanged(DataDomain.installments);
  }

  void dispose() {
    for (final StreamController<void> controller in _controllers.values) {
      controller.close();
    }
  }
}
