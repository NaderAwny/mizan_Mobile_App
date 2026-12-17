import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// AssistantTtsService — صوت "يا ميزان" (Text-To-Speech على الجهاز)
///
/// نفس نمط [AssistantAudioService]: واجهة + تنفيذ LazySingleton، وإعدادات
/// محفوظة في SharedPreferences. النطق بيتم بمحرك صوت الجهاز (مجاني/أوفلاين)،
/// ولو الصوت العربي مش متاح على الجهاز الخدمة بتسكت بأمان بدل ما تنطق
/// بلغة غلط أو ترمي خطأ يكسر حلقة المحادثة.
/// ─────────────────────────────────────────────────────────────────────────────
abstract class AssistantTtsService {
  /// تهيئة المحرك واختيار أفضل صوت عربي متاح (ar-EG ثم أي ar).
  /// بترجع true لو فيه صوت عربي جاهز للنطق.
  Future<bool> initialize();

  /// هل الصوت العربي متاح على الجهاز ده؟
  bool get isArabicAvailable;

  /// هل النطق مفعّل من إعدادات المستخدم؟ (افتراضياً مفعّل لحلقة الصوت)
  Future<bool> isEnabled();
  Future<void> setEnabled(bool enabled);

  /// سرعة النطق (0.0 – 1.0 بمقياس flutter_tts، الافتراضي 0.5).
  Future<double> speechRate();
  Future<void> setSpeechRate(double rate);

  /// نبرة الصوت (0.5 – 2.0، الافتراضي 1.0).
  Future<double> pitch();
  Future<void> setPitch(double pitch);

  /// إشعار ناطق: افتراضياً مقفول، ولازم المستخدم يفعّله صراحة.
  Future<bool> isSpokenNotificationsEnabled();
  Future<void> setSpokenNotificationsEnabled(bool enabled);

  /// خصوصية الإشعار الناطق: إخفاء المبالغ من النص المنطوق (افتراضياً مفعّل).
  Future<bool> isHideAmountsInSpokenNotifications();
  Future<void> setHideAmountsInSpokenNotifications(bool hide);

  /// ينطق النص وينتظر لحد ما يخلص (أو يتوقف بـ [stop]).
  /// بيرجع true لو النطق بدأ فعلاً، وfalse لو مقفول/مش متاح/نص فاضي.
  Future<bool> speak(String text);

  /// إيقاف فوري للنطق الحالي (مقاطعة من المستخدم أو بدء الاستماع).
  Future<void> stop();

  bool get isSpeaking;

  void dispose();
}

@LazySingleton(as: AssistantTtsService)
class AssistantTtsServiceImpl implements AssistantTtsService {
  final SharedPreferences _prefs;
  final FlutterTts _tts;

  bool _initialized = false;
  bool _arabicAvailable = false;
  bool _isSpeaking = false;
  Future<bool>? _initFuture;

  static const String keyEnabled = 'assistant_tts_enabled';
  static const String keyRate = 'assistant_tts_rate';
  static const String keyPitch = 'assistant_tts_pitch';
  static const String keySpokenNotifications =
      'assistant_spoken_notifications_enabled';
  static const String keyHideAmounts =
      'assistant_spoken_notifications_hide_amounts';

  /// نص إشعار مهم وصل والتطبيق في الخلفية، بيتنطق عند الرجوع للتطبيق.
  /// (النطق من FCM background isolate غير موثوق، فبنخزّن وننطق في foreground.)
  static const String keyPendingSpokenNotification =
      'assistant_pending_spoken_notification';
  static const String keyPendingSpokenNotificationAt =
      'assistant_pending_spoken_notification_at';

  static const double defaultRate = 0.5;
  static const double defaultPitch = 1.0;

  AssistantTtsServiceImpl(this._prefs, {FlutterTts? tts})
    : _tts = tts ?? FlutterTts();

  @override
  bool get isArabicAvailable => _arabicAvailable;

  @override
  bool get isSpeaking => _isSpeaking;

  @override
  Future<bool> initialize() {
    if (_initialized) return Future<bool>.value(_arabicAvailable);
    return _initFuture ??= _doInitialize();
  }

  Future<bool> _doInitialize() async {
    try {
      // speak() لازم يستنى لحد ما النطق يخلص عشان حلقة المحادثة
      // ما تبدأش تسمع وميزان لسه بيتكلم.
      await _tts.awaitSpeakCompletion(true);
      await _tts.setVolume(1.0);
      await _tts.setSpeechRate(await speechRate());
      await _tts.setPitch(await pitch());

      _tts.setStartHandler(() => _isSpeaking = true);
      _tts.setCompletionHandler(() => _isSpeaking = false);
      _tts.setCancelHandler(() => _isSpeaking = false);
      _tts.setErrorHandler((dynamic _) => _isSpeaking = false);

      _arabicAvailable = await _selectArabicLanguage();
      _initialized = true;
      return _arabicAvailable;
    } catch (e) {
      debugPrint('[AssistantTts] initialize error: $e');
      _initialized = true;
      _arabicAvailable = false;
      return false;
    } finally {
      _initFuture = null;
    }
  }

  /// بيجرّب ar-EG الأول، وبعدين أي لغة عربية متاحة على الجهاز.
  Future<bool> _selectArabicLanguage() async {
    const List<String> preferred = <String>['ar-EG', 'ar_EG', 'ar'];
    for (final String language in preferred) {
      try {
        final dynamic available = await _tts.isLanguageAvailable(language);
        if (available == true) {
          await _tts.setLanguage(language);
          return true;
        }
      } catch (_) {
        // كمّل للغة اللي بعدها
      }
    }

    try {
      final dynamic languages = await _tts.getLanguages;
      if (languages is List) {
        for (final dynamic language in languages) {
          final String code = language.toString();
          if (code.toLowerCase().startsWith('ar')) {
            await _tts.setLanguage(code);
            return true;
          }
        }
      }
    } catch (_) {
      // مفيش قائمة لغات — هنعتبر العربي غير متاح
    }
    return false;
  }

  @override
  Future<bool> isEnabled() async => _prefs.getBool(keyEnabled) ?? true;

  @override
  Future<void> setEnabled(bool enabled) async {
    await _prefs.setBool(keyEnabled, enabled);
    if (!enabled) await stop();
  }

  @override
  Future<double> speechRate() async {
    final double rate = _prefs.getDouble(keyRate) ?? defaultRate;
    return rate.clamp(0.1, 1.0);
  }

  @override
  Future<void> setSpeechRate(double rate) async {
    final double clamped = rate.clamp(0.1, 1.0);
    await _prefs.setDouble(keyRate, clamped);
    if (_initialized) {
      try {
        await _tts.setSpeechRate(clamped);
      } catch (_) {}
    }
  }

  @override
  Future<double> pitch() async {
    final double value = _prefs.getDouble(keyPitch) ?? defaultPitch;
    return value.clamp(0.5, 2.0);
  }

  @override
  Future<void> setPitch(double pitch) async {
    final double clamped = pitch.clamp(0.5, 2.0);
    await _prefs.setDouble(keyPitch, clamped);
    if (_initialized) {
      try {
        await _tts.setPitch(clamped);
      } catch (_) {}
    }
  }

  @override
  Future<bool> isSpokenNotificationsEnabled() async =>
      _prefs.getBool(keySpokenNotifications) ?? false;

  @override
  Future<void> setSpokenNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(keySpokenNotifications, enabled);
    if (!enabled) {
      await _prefs.remove(keyPendingSpokenNotification);
      await _prefs.remove(keyPendingSpokenNotificationAt);
    }
  }

  @override
  Future<bool> isHideAmountsInSpokenNotifications() async =>
      _prefs.getBool(keyHideAmounts) ?? true;

  @override
  Future<void> setHideAmountsInSpokenNotifications(bool hide) async {
    await _prefs.setBool(keyHideAmounts, hide);
  }

  @override
  Future<bool> speak(String text) async {
    final String clean = text.trim();
    if (clean.isEmpty) return false;
    if (!await isEnabled()) return false;

    final bool ready = await initialize();
    if (!ready) {
      // مفيش صوت عربي على الجهاز: نسكت بأمان بدل نطق غلط.
      debugPrint('[AssistantTts] Arabic voice not available, skipping speak');
      return false;
    }

    try {
      await stop();
      _isSpeaking = true;
      final dynamic result = await _tts.speak(clean);
      _isSpeaking = false;
      // flutter_tts بيرجع 1 عند النجاح على أندرويد/iOS.
      return result == 1 || result == true;
    } catch (e) {
      _isSpeaking = false;
      debugPrint('[AssistantTts] speak error: $e');
      return false;
    }
  }

  @override
  Future<void> stop() async {
    if (!_initialized && !_isSpeaking) return;
    try {
      await _tts.stop();
    } catch (_) {}
    _isSpeaking = false;
  }

  @override
  void dispose() {
    unawaited(stop());
  }
}
