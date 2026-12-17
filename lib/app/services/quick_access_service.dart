import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mizan/app/router/app_router.dart';
import 'package:mizan/app/router/routes.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// QuickAccessService — فتح "يا ميزان" في وضع الاستماع بضغطة واحدة
///
/// مصادر الفتح السريع على أندرويد: App Shortcut / Quick Settings Tile /
/// Home Widget. كلها بتفتح MainActivity بـ extra اسمه auto_listen،
/// وMainActivity بيوصّله هنا عبر MethodChannel.
///
/// عند الفتح البارد التطبيق بيعدّي على Splash الأول، فالخدمة بتحتفظ
/// بطلب معلّق وبتتنقل لشاشة المساعد أول ما نوصل للهوم (يعني بعد
/// التأكد من تسجيل الدخول)، بدل ما تقفز فوق شاشة الدخول.
/// ─────────────────────────────────────────────────────────────────────────────
class QuickAccessService {
  QuickAccessService._();

  static const MethodChannel _channel = MethodChannel('mizan/quick_access');

  static bool _initialized = false;
  static bool _pendingAutoListen = false;
  static Timer? _navigationTimer;

  /// يُستدعى مرة واحدة من main() بعد configureDependencies.
  static Future<void> initialize() async {
    if (_initialized) return;
    _initialized = true;

    _channel.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'openAssistantAutoListen') {
        _requestAutoListen();
      }
      return null;
    });

    try {
      final bool? initial = await _channel.invokeMethod<bool>(
        'consumeInitialAutoListen',
      );
      if (initial == true) {
        _requestAutoListen();
      }
    } catch (e) {
      // iOS أو بيئة من غير القناة: مفيش وصول سريع، وده طبيعي.
      debugPrint('[QuickAccess] channel unavailable: $e');
    }
  }

  static void _requestAutoListen() {
    _pendingAutoListen = true;
    _tryNavigate(attempt: 0);
  }

  /// محاولة التنقل لشاشة المساعد في وضع الاستماع.
  /// لو لسه على Splash بنستنى، ولو على شاشة الدخول بنلغي الطلب
  /// (المستخدم لازم يسجّل دخوله الأول).
  static void _tryNavigate({required int attempt}) {
    if (!_pendingAutoListen) return;
    _navigationTimer?.cancel();

    String currentPath = '';
    try {
      currentPath =
          AppRouter.router.routerDelegate.currentConfiguration.uri.path;
    } catch (_) {
      currentPath = '';
    }

    if (currentPath == Routes.assistantRoute) {
      // المساعد مفتوح أصلاً: الشاشة نفسها هتلقط الطلب المعلّق.
      return;
    }

    if (currentPath == Routes.homeRoute) {
      _pendingAutoListen = false;
      AppRouter.router.push(Routes.assistantRoute, extra: true);
      return;
    }

    if (currentPath == Routes.sendOtpRoute ||
        currentPath == Routes.onBoardingRoute ||
        currentPath == Routes.registerRoute ||
        currentPath == Routes.selectUserRoute ||
        currentPath == Routes.authVerificationRoute) {
      _pendingAutoListen = false;
      return;
    }

    // لسه Splash أو تنقّل جارٍ: حاول تاني لحد 30 ثانية كحد أقصى.
    if (attempt >= 60) {
      _pendingAutoListen = false;
      return;
    }
    _navigationTimer = Timer(const Duration(milliseconds: 500), () {
      _tryNavigate(attempt: attempt + 1);
    });
  }

  /// شاشة المساعد بتسأل عند فتحها: فيه طلب استماع تلقائي معلّق؟
  static bool consumePendingAutoListen() {
    final bool pending = _pendingAutoListen;
    _pendingAutoListen = false;
    _navigationTimer?.cancel();
    return pending;
  }
}
