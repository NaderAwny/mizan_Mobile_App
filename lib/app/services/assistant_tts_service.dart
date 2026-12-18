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

  /// آخر سبب معروف لفشل النطق (للعرض على المستخدم بدل الصمت)، أو null.
  String? get lastError;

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
  String? _lastError;
  Future<bool>? _initFuture;

  /// رسالة واضحة لو مفيش صوت عربي على الجهاز.
  static const String noArabicVoiceMessage =
      'مفيش صوت عربي متثبت على الجهاز. افتح إعدادات الجهاز ← '
      'الإدارة العامة ← تحويل النص إلى كلام، وثبّت صوت عربي، '
      'وبعدين ارجع جرّب الصوت من هنا.';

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
  String? get lastError => _lastError;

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
      _tts.setErrorHandler((dynamic message) {
        _isSpeaking = false;
        _lastError = 'محرك الصوت رجّع خطأ: $message';
        debugPrint('[AssistantTts] engine error: $message');
      });

      _arabicAvailable = await _selectArabicLanguage();
      _initialized = true;
      if (!_arabicAvailable) {
        _lastError = noArabicVoiceMessage;
        debugPrint('[AssistantTts] no Arabic voice found on device');
      } else {
        _lastError = null;
      }
      return _arabicAvailable;
    } catch (e) {
      // ما نثبّتش الفشل للأبد: المحاولة الجاية تعيد التهيئة،
      // لأن محرك Samsung ممكن يكون لسه بيقوم أول مرة.
      debugPrint('[AssistantTts] initialize error: $e');
      _initialized = false;
      _arabicAvailable = false;
      _lastError = 'تعذّرت تهيئة محرك الصوت: $e';
      return false;
    } finally {
      _initFuture = null;
    }
  }

  /// نتيجة setLanguage: على أندرويد 0/1/2 نجاح و-1/-2 فشل
  /// (بيانات ناقصة/لغة غير مدعومة)، وعلى iOS ‏1 نجاح و0 فشل.
  static bool isSetLanguageSuccess(dynamic result, {required bool isAndroid}) {
    if (result == true) return true;
    if (result is num) return isAndroid ? result >= 0 : result == 1;
    return false;
  }

  /// بيختار أفضل كود لغة عربي من قائمة لغات الجهاز (ar-EG الأول).
  static String? pickArabicLanguage(Iterable<dynamic> languages) {
    final List<String> codes = languages
        .map((dynamic e) => e.toString())
        .where((String c) => c.toLowerCase().replaceAll('_', '-').startsWith('ar'))
        .toList();
    if (codes.isEmpty) return null;
    for (final String preferred in <String>['ar-eg', 'ar']) {
      for (final String code in codes) {
        if (code.toLowerCase().replaceAll('_', '-') == preferred) return code;
      }
    }
    return codes.first;
  }

  /// بيختار أفضل صوت عربي من أصوات الجهاز (ar-EG الأول).
  static Map<String, String>? pickArabicVoice(Iterable<dynamic> voices) {
    final List<Map<String, String>> arabic = <Map<String, String>>[];
    for (final dynamic voice in voices) {
      if (voice is Map) {
        final String name = '${voice['name'] ?? ''}';
        final String locale = '${voice['locale'] ?? ''}';
        if (name.isNotEmpty &&
            locale.toLowerCase().replaceAll('_', '-').startsWith('ar')) {
          arabic.add(<String, String>{'name': name, 'locale': locale});
        }
      }
    }
    if (arabic.isEmpty) return null;
    for (final Map<String, String> voice in arabic) {
      if (voice['locale']!.toLowerCase().replaceAll('_', '-') == 'ar-eg') {
        return voice;
      }
    }
    return arabic.first;
  }

  Future<bool> _trySetLanguage(String language) async {
    try {
      final dynamic result = await _tts.setLanguage(language);
      final bool ok = isSetLanguageSuccess(
        result,
        isAndroid: defaultTargetPlatform == TargetPlatform.android,
      );
      debugPrint('[AssistantTts] setLanguage($language) -> $result (ok=$ok)');
      return ok;
    } catch (e) {
      debugPrint('[AssistantTts] setLanguage($language) error: $e');
      return false;
    }
  }

  /// fallback متدرج: صوت عربي من أصوات الجهاز، ثم ar-EG، ثم ar،
  /// ثم أي لغة عربية في قائمة الجهاز. فشل خطوة ما بيوقفش اللي بعدها.
  Future<bool> _selectArabicLanguage() async {
    try {
      final dynamic voices = await _tts.getVoices;
      if (voices is List) {
        final Map<String, String>? voice = pickArabicVoice(voices);
        if (voice != null) {
          final dynamic result = await _tts.setVoice(voice);
          debugPrint('[AssistantTts] setVoice($voice) -> $result');
          if (await _trySetLanguage(voice['locale']!)) return true;
          // الصوت اتعيّن حتى لو setLanguage رجّع فشل على Samsung.
          return true;
        }
      }
    } catch (e) {
      debugPrint('[AssistantTts] getVoices error: $e');
    }

    for (final String language in <String>['ar-EG', 'ar_EG', 'ar']) {
      try {
        final dynamic available = await _tts.isLanguageAvailable(language);
        debugPrint(
          '[AssistantTts] isLanguageAvailable($language) -> $available',
        );
        if (available == true || available == 1) {
          if (await _trySetLanguage(language)) return true;
        }
      } catch (e) {
        debugPrint('[AssistantTts] isLanguageAvailable($language) error: $e');
      }
    }

    try {
      final dynamic languages = await _tts.getLanguages;
      if (languages is List) {
        final String? code = pickArabicLanguage(languages);
        if (code != null && await _trySetLanguage(code)) return true;
      }
    } catch (e) {
      debugPrint('[AssistantTts] getLanguages error: $e');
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

    await initialize();
    // ما بنبوّبش النطق على نتيجة كشف الصوت: على Samsung الكشف ممكن
    // يقول «مش متاح» والمحرك ينطق عادي، فبنجرب النطق فعلاً، ولو فشل
    // بنعيد اختيار اللغة مرة ونحاول تاني قبل ما نستسلم.
    for (int attempt = 0; attempt < 2; attempt++) {
      try {
        await stop();
        _isSpeaking = true;
        final dynamic result = await _tts.speak(clean);
        _isSpeaking = false;
        debugPrint('[AssistantTts] speak attempt ${attempt + 1} -> $result');
        // flutter_tts بيرجع 1 عند النجاح على أندرويد/iOS.
        if (result == 1 || result == true) {
          _lastError = null;
          return true;
        }
        _lastError = _arabicAvailable
            ? 'محرك الصوت رفض النطق (النتيجة: $result).'
            : noArabicVoiceMessage;
      } catch (e) {
        _isSpeaking = false;
        debugPrint('[AssistantTts] speak error: $e');
        _lastError = 'خطأ أثناء النطق: $e';
      }
      if (attempt == 0) {
        _arabicAvailable = await _selectArabicLanguage();
      }
    }
    return false;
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
