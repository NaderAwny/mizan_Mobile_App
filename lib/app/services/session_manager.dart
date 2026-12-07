import 'dart:async';
import 'package:injectable/injectable.dart';

@lazySingleton
class SessionManager {
  final StreamController<void> _controller = StreamController<void>.broadcast();

  /// UI layer تسمع عليه وتعمل redirect لشاشة تسجيل الدخول مع مسح بيانات الجلسة.
  Stream<void> get onSessionExpired => _controller.stream;

  void notifySessionExpired() => _controller.add(null);

  void dispose() => _controller.close();
}
