import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/app/services/speech_logic.dart';

void main() {
  group('chooseVoiceEngine', () {
    test('صوت الجهاز لو العربي شغال', () {
      expect(
        chooseVoiceEngine(
          deviceArabicAvailable: true,
          deviceFailedBefore: false,
        ),
        VoiceEngine.device,
      );
    });

    test('سيرفر لو مفيش عربي على الجهاز', () {
      expect(
        chooseVoiceEngine(
          deviceArabicAvailable: false,
          deviceFailedBefore: false,
        ),
        VoiceEngine.server,
      );
    });

    test('سيرفر لو الجهاز فشل قبل كده حتى لو بيقول متاح', () {
      expect(
        chooseVoiceEngine(
          deviceArabicAvailable: true,
          deviceFailedBefore: true,
        ),
        VoiceEngine.server,
      );
    });
  });

  group('splitIntoSentences', () {
    test('بيقسم على الترقيم العربي والإنجليزي', () {
      expect(
        splitIntoSentences('أهلاً بيك. عندك ٣ أقساط مستحقة؟ راجعهم دلوقتي!'),
        <String>['أهلاً بيك.', 'عندك ٣ أقساط مستحقة؟', 'راجعهم دلوقتي!'],
      );
    });

    test('نص فاضي يرجع فاضي', () {
      expect(splitIntoSentences('   '), isEmpty);
    });
  });

  group('hideAmountsForSpeech', () {
    test('بيخفي المبلغ والعملة', () {
      final String hidden =
          hideAmountsForSpeech('تنبيه: قسط أحمد 1,500 جنيه متأخر');
      expect(hidden.contains('1,500'), isFalse);
      expect(hidden.contains('جنيه'), isFalse);
      expect(hidden.contains('أحمد'), isTrue);
    });
  });

  group('isUrgentNotification', () {
    test('من بيانات FCM', () {
      expect(
        isUrgentNotification(
          title: 'تنبيه',
          body: '',
          data: const <String, dynamic>{'urgent': 'true'},
        ),
        isTrue,
      );
    });

    test('من كلمات النص', () {
      expect(
        isUrgentNotification(title: 'قسط متأخر', body: 'أحمد'),
        isTrue,
      );
      expect(
        isUrgentNotification(title: 'ملخص الأسبوع', body: 'تمام'),
        isFalse,
      );
    });
  });

  group('isWavBytes', () {
    test('بيتعرف على WAV ويرفض غيره', () {
      expect(
        isWavBytes(<int>[0x52, 0x49, 0x46, 0x46, 0, 0, 0, 0, 0x57, 0x41, 0x56, 0x45]),
        isTrue,
      );
      expect(isWavBytes(<int>[1, 2, 3]), isFalse);
    });
  });
}
