import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:mizan/app/services/speech_logic.dart';
import 'package:mizan/domain/repository/raas/raas_repository.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum SpeechStatus { idle, checking, speakingDevice, speakingServer, failed }

/// نطق عربي يشتغل على أي جهاز:
/// ١) صوت الجهاز (flutter_tts) لو العربي متاح فعلاً وله صوت مسجل.
/// ٢) fallback صوت السيرفر POST /api/assistant/speak (WAV) — ده الحل
///    لأجهزة صوتها العربي بايظ رغم إنه «موجود» في الإعدادات.
/// الرد بيتقسم جمل وتتنطق تباعاً من طابور، والمقاطعة بتوقف فوراً.
///
/// ملحوظة صريحة: ده مش Gemini Live — مفيش full-duplex ولا streaming
/// للتوكنز؛ دي محادثة أدوار: استماع ← رد كامل ← نطق جملة جملة ← استماع.
class SpeechOutputService {
  final RaasRepository _repository;
  final SharedPreferences _prefs;
  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _player = AudioPlayer();

  static const String _kDeviceFailed = 'raas_device_tts_failed';

  final ValueNotifier<SpeechStatus> status =
      ValueNotifier<SpeechStatus>(SpeechStatus.idle);
  final ValueNotifier<VoiceEngine> lastEngine =
      ValueNotifier<VoiceEngine>(VoiceEngine.none);

  bool? _deviceArabicAvailable;
  final List<String> _queue = <String>[];
  bool _draining = false;
  int _generation = 0;
  Completer<void>? _queueEmptyCompleter;

  SpeechOutputService(this._repository, this._prefs);

  bool get isSpeaking =>
      status.value == SpeechStatus.speakingDevice ||
      status.value == SpeechStatus.speakingServer;

  /// هل صوت الجهاز العربي موجود فعلاً؟ بنتحقق من اللغة والأصوات المسجلة،
  /// لأن أجهزة كتير بتقول «العربي متاح» من غير صوت شغال.
  Future<bool> deviceArabicAvailable() async {
    if (_deviceArabicAvailable != null) return _deviceArabicAvailable!;
    try {
      final dynamic available = await _tts.isLanguageAvailable('ar-EG');
      bool ok = available == true || available == 1;
      if (!ok) {
        final dynamic ar = await _tts.isLanguageAvailable('ar');
        ok = ar == true || ar == 1;
      }
      if (ok) {
        final dynamic voices = await _tts.getVoices;
        if (voices is List && voices.isNotEmpty) {
          ok = voices.any((dynamic v) {
            if (v is Map) {
              final String locale = v['locale']?.toString() ?? '';
              return locale.toLowerCase().startsWith('ar');
            }
            return false;
          });
        }
      }
      _deviceArabicAvailable = ok;
    } catch (_) {
      _deviceArabicAvailable = false;
    }
    return _deviceArabicAvailable!;
  }

  bool get _deviceFailedBefore => _prefs.getBool(_kDeviceFailed) ?? false;

  Future<VoiceEngine> currentEngine() async {
    return chooseVoiceEngine(
      deviceArabicAvailable: await deviceArabicAvailable(),
      deviceFailedBefore: _deviceFailedBefore,
    );
  }

  /// نطق نص كامل (بيتقسم جمل). بيرجع لما الطابور يفضى أو يتقاطع.
  Future<void> speak(String text, {bool forceServer = false}) async {
    final List<String> sentences = splitIntoSentences(text);
    if (sentences.isEmpty) return;
    _queue.addAll(sentences);
    unawaited(_drain(forceServer: forceServer));
    await queueEmpty;
  }

  /// إضافة جملة للطابور أثناء ما الرد لسه بيتبني (أقرب بديل مجاني للبث).
  void enqueueSentence(String sentence) {
    final String clean = sentence.trim();
    if (clean.isEmpty) return;
    _queue.add(clean);
    unawaited(_drain());
  }

  Future<void> get queueEmpty {
    if (!_draining && _queue.isEmpty) return Future<void>.value();
    return (_queueEmptyCompleter ??= Completer<void>()).future;
  }

  /// مقاطعة فورية بالميكروفون أو زرار الإيقاف.
  Future<void> interrupt() async {
    _generation++;
    _queue.clear();
    try {
      await _tts.stop();
    } catch (_) {}
    try {
      await _player.stop();
    } catch (_) {}
    status.value = SpeechStatus.idle;
    _completeQueueWaiters();
  }

  Future<void> _drain({bool forceServer = false}) async {
    if (_draining) return;
    _draining = true;
    final int generation = _generation;
    try {
      while (_queue.isNotEmpty && generation == _generation) {
        final String sentence = _queue.removeAt(0);
        final bool ok = await _speakOne(sentence, forceServer: forceServer);
        if (!ok && generation == _generation) {
          status.value = SpeechStatus.failed;
          _queue.clear();
          break;
        }
      }
    } finally {
      _draining = false;
      // جمل اتضافت أثناء مقاطعة/تفريغ — كمّل بيها بدل ما تقف.
      if (_queue.isNotEmpty && generation != _generation) {
        unawaited(_drain());
        return;
      }
      if (generation == _generation &&
          status.value != SpeechStatus.failed) {
        status.value = SpeechStatus.idle;
      }
      _completeQueueWaiters();
    }
  }

  void _completeQueueWaiters() {
    final Completer<void>? c = _queueEmptyCompleter;
    _queueEmptyCompleter = null;
    if (c != null && !c.isCompleted) c.complete();
  }

  Future<bool> _speakOne(String sentence, {bool forceServer = false}) async {
    status.value = SpeechStatus.checking;
    final VoiceEngine engine = chooseVoiceEngine(
      deviceArabicAvailable: await deviceArabicAvailable(),
      deviceFailedBefore: _deviceFailedBefore,
      forceServer: forceServer,
    );
    if (engine == VoiceEngine.device) {
      final bool ok = await _speakWithDevice(sentence);
      if (ok) {
        lastEngine.value = VoiceEngine.device;
        return true;
      }
      // الجهاز فشل فعلياً — علّم عليه وروّح للسيرفر من هنا ورايح.
      await _prefs.setBool(_kDeviceFailed, true);
      _deviceArabicAvailable = false;
    }
    final bool ok = await _speakWithServer(sentence);
    if (ok) lastEngine.value = VoiceEngine.server;
    return ok;
  }

  Future<bool> _speakWithDevice(String sentence) async {
    try {
      await _tts.setLanguage('ar-EG');
      await _tts.setSpeechRate(0.5);
      await _tts.setPitch(1.0);
      await _tts.awaitSpeakCompletion(true);
      status.value = SpeechStatus.speakingDevice;
      final dynamic result = await _tts.speak(sentence)
          .timeout(const Duration(seconds: 30), onTimeout: () => 0);
      return result == 1 || result == true;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _speakWithServer(String sentence) async {
    try {
      final result = await _repository.speak(sentence);
      return await result.fold<Future<bool>>(
        (_) async => false,
        (Uint8List bytes) async {
          if (!isWavBytes(bytes)) return false;
          final Directory dir = await getTemporaryDirectory();
          final File file = File(
            '${dir.path}/mizan_speak_${DateTime.now().microsecondsSinceEpoch}.wav',
          );
          await file.writeAsBytes(bytes, flush: true);
          status.value = SpeechStatus.speakingServer;
          final Completer<bool> done = Completer<bool>();
          late final StreamSubscription<void> sub;
          sub = _player.onPlayerComplete.listen((_) {
            if (!done.isCompleted) done.complete(true);
          });
          await _player.play(DeviceFileSource(file.path));
          final bool ok = await done.future.timeout(
            const Duration(seconds: 60),
            onTimeout: () => false,
          );
          await sub.cancel();
          try {
            await file.delete();
          } catch (_) {}
          return ok;
        },
      );
    } catch (_) {
      return false;
    }
  }

  /// زرار «جرّب الصوت»: بينطق فعلياً ويرجع المحرك اللي اشتغل.
  Future<VoiceEngine> testVoice() async {
    await interrupt();
    final bool ok = await _speakOne('أهلاً بيك في ميزان، الصوت شغال تمام.');
    status.value = ok ? SpeechStatus.idle : SpeechStatus.failed;
    return ok ? lastEngine.value : VoiceEngine.none;
  }
}
