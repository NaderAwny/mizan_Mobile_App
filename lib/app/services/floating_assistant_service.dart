import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// الأيقونة العائمة (أندرويد فقط) فوق أي شاشة.
///
/// حدود صريحة:
/// - محتاجة سماح صريح SYSTEM_ALERT_WINDOW من شاشة إعدادات النظام؛
///   مفيش طريقة تانية ومينفعش تتطلب من جوه التطبيق مباشرة.
/// - Google Play: استخدام «العرض فوق التطبيقات» + Foreground Service
///   من نوع specialUse محتاج إعلان وتبرير في Play Console، وممكن يترفض
///   لو المراجع شافه مش أساسي — لازم يفضل اختياري ومقفول افتراضياً.
/// - بعض الشركات (Xiaomi/Huawei) بتقتل الخدمة أو محتاجة سماح إضافي
///   للبدء التلقائي؛ الأيقونة ممكن تختفي بعد إعادة التشغيل.
/// - iOS: مفيش overlay فوق التطبيقات أصلاً — الميزة أندرويد بس.
class FloatingAssistantService {
  static const MethodChannel _channel =
      MethodChannel('mizan/floating_assistant');

  void Function()? _onOpenAssistant;

  bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// تسجيل استقبال دوسة الأيقونة (وفتح التطبيق منها وهو مقفول).
  Future<void> init({required void Function() onOpenAssistant}) async {
    _onOpenAssistant = onOpenAssistant;
    if (!isSupported) return;
    _channel.setMethodCallHandler((MethodCall call) async {
      if (call.method == 'openAssistant') _onOpenAssistant?.call();
      return null;
    });
    try {
      final bool? initial =
          await _channel.invokeMethod<bool>('getInitialOpenAssistant');
      if (initial == true) {
        // تأجيل بسيط لحد ما الـ router يبقى جاهز.
        Future<void>.delayed(const Duration(milliseconds: 600), () {
          _onOpenAssistant?.call();
        });
      }
    } catch (_) {}
  }

  Future<bool> canDrawOverlays() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('canDrawOverlays') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// بيفتح شاشة سماح النظام — المستخدم يفعّل ويرجع بنفسه.
  Future<void> requestOverlayPermission() async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<void>('requestOverlayPermission');
    } catch (_) {}
  }

  Future<bool> isRunning() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('isRunning') ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<bool> start() async {
    if (!isSupported) return false;
    try {
      return await _channel.invokeMethod<bool>('start') ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> stop() async {
    if (!isSupported) return;
    try {
      await _channel.invokeMethod<void>('stop');
    } catch (_) {}
  }
}
