import 'package:flutter/foundation.dart';
import 'package:mizan/app/services/raas_settings_service.dart';
import 'package:mizan/app/services/speech_logic.dart';
import 'package:mizan/app/services/speech_output_service.dart';

/// نطق التنبيهات المستعجلة (opt-in).
///
/// حدود أندرويد بصراحة: والتطبيق في المقدمة النطق بيشتغل فوراً.
/// والتطبيق في الخلفية/مقفول، أندرويد بيقيّد تشغيل الصوت وTTS من
/// الخلفية (وFCM background handler بيشتغل في isolate منفصل)، فالنطق
/// الفوري هناك مش مضمون ولا مسموح بيه بثقة — بنخزن التنبيه ويتنطق
/// أول ما صاحب المحل يرجع للتطبيق. المبالغ مخفية افتراضياً.
class SpokenNotificationService {
  final RaasSettingsService _settings;
  final SpeechOutputService _speech;

  SpokenNotificationService(this._settings, this._speech);

  String _spokenText(String title, String body) {
    String text = body.isEmpty ? title : '$title. $body';
    if (_settings.hideAmounts) text = hideAmountsForSpeech(text);
    return text;
  }

  /// والتطبيق مفتوح: انطق فوراً لو مستعجل ومفعّل.
  Future<void> maybeSpeakForeground({
    required String title,
    required String body,
    Map<String, dynamic> data = const <String, dynamic>{},
  }) async {
    if (!_settings.spokenUrgentEnabled) return;
    if (!isUrgentNotification(title: title, body: body, data: data)) return;
    await _speech.speak(_spokenText(title, body));
  }

  /// عند الرجوع للتطبيق: انطق اللي اتخزن من الخلفية.
  Future<void> speakQueuedOnResume() async {
    if (!_settings.spokenUrgentEnabled) return;
    final List<String> queued = await _settings.takePendingSpoken();
    for (final String text in queued) {
      debugPrint('[SpokenNotification] queued: $text');
      await _speech.speak(text);
    }
  }

  /// زرار الاختبار: بينطق فعلياً (سيرفر لو الجهاز فشل) بغض النظر عن opt-in.
  Future<VoiceEngine> testSpokenAlert() {
    final String sample = _settings.hideAmounts
        ? hideAmountsForSpeech('تنبيه مستعجل: قسط أحمد 1500 جنيه متأخر من امبارح.')
        : 'تنبيه مستعجل: قسط أحمد 1500 جنيه متأخر من امبارح.';
    return _speech.speak(sample).then((_) => _speech.lastEngine.value);
  }
}
