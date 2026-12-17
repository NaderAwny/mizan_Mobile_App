import 'dart:async';
import 'package:injectable/injectable.dart';

/// Broadcasts domain-level data mutation events so active cubits
/// (e.g. Home dashboard, Transactions list, Statistics/Reports)
/// refresh immediately without relying on shared singleton cubits.
@lazySingleton
class DataRefreshManager {
  final StreamController<void> _transactionsController =
      StreamController<void>.broadcast();

  Stream<void> get onTransactionsChanged => _transactionsController.stream;

  /// نفس الـ stream بس مع debounce (300ms). كل listener ياخد نسخته.
  Stream<void> get onTransactionsChangedDebounced {
    const Duration delay = Duration(milliseconds: 300);
    Timer? timer;
    StreamSubscription<void>? sub;
    late final StreamController<void> controller;
    controller = StreamController<void>(
      onListen: () {
        sub = _transactionsController.stream.listen((_) {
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

  void notifyTransactionsChanged() {
    if (!_transactionsController.isClosed) {
      _transactionsController.add(null);
    }
  }

  void dispose() => _transactionsController.close();
}
