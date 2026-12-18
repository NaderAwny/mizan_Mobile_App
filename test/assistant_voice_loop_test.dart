import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/app/services/assistant_tts_service.dart';
import 'package:mizan/domain/model/assistant_model/assistant_model.dart';
import 'package:mizan/presentation/assistant/ux/voice_loop_policy.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('VoiceLoopPolicy.shouldResumeListening', () {
    test('يرجع يسمع بعد سؤال توضيح أو تأكيد', () {
      expect(
        VoiceLoopPolicy.shouldResumeListening(AssistantReplyType.question),
        isTrue,
      );
      expect(
        VoiceLoopPolicy.shouldResumeListening(
          AssistantReplyType.clarification,
        ),
        isTrue,
      );
      expect(
        VoiceLoopPolicy.shouldResumeListening(AssistantReplyType.confirmation),
        isTrue,
      );
    });

    test('يقف بعد رد نهائي', () {
      expect(
        VoiceLoopPolicy.shouldResumeListening(AssistantReplyType.answer),
        isFalse,
      );
      expect(
        VoiceLoopPolicy.shouldResumeListening(AssistantReplyType.success),
        isFalse,
      );
      expect(
        VoiceLoopPolicy.shouldResumeListening(AssistantReplyType.cancelled),
        isFalse,
      );
      expect(
        VoiceLoopPolicy.shouldResumeListening(AssistantReplyType.error),
        isFalse,
      );
    });
  });

  group('VoiceLoopPolicy.classifyConfirmation', () {
    test('تأكيد بصيغ مختلفة', () {
      for (final String text in <String>[
        'أكّد',
        'تمام',
        'أيوه',
        'نعم',
        'موافق',
        'نفذ',
        'تمام أكد',
      ]) {
        expect(
          VoiceLoopPolicy.classifyConfirmation(text),
          VoiceConfirmationIntent.confirm,
          reason: text,
        );
      }
    });

    test('رفض بصيغ مختلفة', () {
      for (final String text in <String>['لأ', 'لا', 'إلغاء', 'الغي', 'بلاش']) {
        expect(
          VoiceLoopPolicy.classifyConfirmation(text),
          VoiceConfirmationIntent.cancel,
          reason: text,
        );
      }
    });

    test('تعديل يتبعت للباك إند', () {
      expect(
        VoiceLoopPolicy.classifyConfirmation('خليها 2500'),
        VoiceConfirmationIntent.modify,
      );
      expect(
        VoiceLoopPolicy.classifyConfirmation('خليها تقسيط على 6 شهور'),
        VoiceConfirmationIntent.modify,
      );
    });

    test('خلاص تنهي المحادثة', () {
      expect(VoiceLoopPolicy.isStopPhrase('خلاص'), isTrue);
      expect(VoiceLoopPolicy.isStopPhrase('كفاية'), isTrue);
      expect(
        VoiceLoopPolicy.classifyConfirmation('خلاص'),
        VoiceConfirmationIntent.stop,
      );
      expect(VoiceLoopPolicy.isStopPhrase('عملية لأحمد بـ 2000'), isFalse);
    });
  });

  group('VoiceLoopPolicy.cleanForSpeech', () {
    test('يشيل تنسيق ماركداون ورموز', () {
      expect(
        VoiceLoopPolicy.cleanForSpeech('**تمام**\n• اتسجلت العملية ✅'),
        'تمام اتسجلت العملية',
      );
    });

    test('يقصّر النص الطويل', () {
      final String long = 'كلمة ' * 300;
      expect(
        VoiceLoopPolicy.cleanForSpeech(long).length,
        lessThanOrEqualTo(603),
      );
    });
  });

  group('VoiceLoopPolicy spoken notifications', () {
    test('إشعار مهم من بيانات الباك إند', () {
      expect(
        VoiceLoopPolicy.isImportantNotification(
          data: <String, dynamic>{'important': 'true'},
          title: 'تنبيه',
          body: '',
        ),
        isTrue,
      );
      expect(
        VoiceLoopPolicy.isImportantNotification(
          data: <String, dynamic>{'type': 'installment_overdue'},
          title: 'تنبيه',
          body: '',
        ),
        isTrue,
      );
    });

    test('إشعار مهم من كلمات مفتاحية، والعادي لأ', () {
      expect(
        VoiceLoopPolicy.isImportantNotification(
          data: <String, dynamic>{},
          title: 'قسط متأخر',
          body: 'أحمد متأخر 6 أيام',
        ),
        isTrue,
      );
      expect(
        VoiceLoopPolicy.isImportantNotification(
          data: <String, dynamic>{},
          title: 'أهلاً بيك في ميزان',
          body: 'شوف الجديد',
        ),
        isFalse,
      );
    });

    test('إخفاء المبالغ من النص المنطوق', () {
      final String spoken = VoiceLoopPolicy.buildSpokenNotificationText(
        title: 'قسط مستحق',
        body: 'أحمد عليه 2,500 جنيه النهاردة',
        hideAmounts: true,
      );
      expect(spoken.contains('2,500'), isFalse);
      expect(spoken.contains('مبلغ مالي'), isTrue);

      final String spokenWithAmounts =
          VoiceLoopPolicy.buildSpokenNotificationText(
            title: 'قسط مستحق',
            body: 'أحمد عليه 2500 جنيه النهاردة',
            hideAmounts: false,
          );
      // المبلغ الظاهر بيتنسق بفواصل آلاف + جنيه
      expect(spokenWithAmounts.contains('2,500 جنيه'), isTrue);
    });

    test('إخفاء المبلغ ما يخفيش الأيام، وتاريخ ISO ما يتنطقش', () {
      final String spoken = VoiceLoopPolicy.buildSpokenNotificationText(
        title: 'قسط أحمد متأخر: 2,500 جنيه',
        body: 'القسط متأخر 6 أيام من 2026-12-11. افتح التذكيرات وابعتله واتساب.',
        hideAmounts: true,
      );
      expect(spoken.contains('2,500'), isFalse);
      expect(spoken.contains('مبلغ مالي'), isTrue);
      expect(spoken.contains('6 أيام'), isTrue);
      expect(spoken.contains('2026-12-11'), isFalse);
    });

    test('عنوان بس: خطوة جاية، ومن غير تكرار اسم ميزان', () {
      final String spoken = VoiceLoopPolicy.buildSpokenNotificationText(
        title: 'ميزان: عندك تنبيه جديد',
        body: '',
        hideAmounts: true,
      );
      expect(spoken, startsWith('ميزان: عندك تنبيه جديد.'));
      expect(spoken, contains('افتح ميزان عشان تشوف التفاصيل'));
      expect('ميزان: ميزان'.allMatches(spoken).length, 0);
    });
  });

  group('AssistantTtsService settings', () {
    late AssistantTtsServiceImpl service;

    setUp(() async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      service = AssistantTtsServiceImpl(prefs);
    });

    test('القيم الافتراضية: النطق مفعّل والإشعار الناطق مقفول', () async {
      expect(await service.isEnabled(), isTrue);
      expect(await service.isSpokenNotificationsEnabled(), isFalse);
      expect(await service.isHideAmountsInSpokenNotifications(), isTrue);
      expect(await service.speechRate(), AssistantTtsServiceImpl.defaultRate);
    });

    test('حفظ الإعدادات وقراءتها', () async {
      await service.setEnabled(false);
      await service.setSpokenNotificationsEnabled(true);
      await service.setHideAmountsInSpokenNotifications(false);
      await service.setSpeechRate(0.65);

      expect(await service.isEnabled(), isFalse);
      expect(await service.isSpokenNotificationsEnabled(), isTrue);
      expect(await service.isHideAmountsInSpokenNotifications(), isFalse);
      expect(await service.speechRate(), 0.65);
    });

    test('اختيار اللغة العربية: ar-EG الأول ثم أي عربي', () {
      expect(
        AssistantTtsServiceImpl.pickArabicLanguage(<dynamic>[
          'en-US',
          'ar-SA',
          'ar_EG',
        ]),
        'ar_EG',
      );
      expect(
        AssistantTtsServiceImpl.pickArabicLanguage(<dynamic>['ar-SA', 'en']),
        'ar-SA',
      );
      expect(
        AssistantTtsServiceImpl.pickArabicLanguage(<dynamic>['en-US']),
        isNull,
      );
    });

    test('اختيار الصوت العربي من أصوات الجهاز', () {
      expect(
        AssistantTtsServiceImpl.pickArabicVoice(<dynamic>[
          <String, String>{'name': 'en voice', 'locale': 'en-US'},
          <String, String>{'name': 'ar sa', 'locale': 'ar-SA'},
          <String, String>{'name': 'ar eg', 'locale': 'ar-EG'},
        ]),
        <String, String>{'name': 'ar eg', 'locale': 'ar-EG'},
      );
      expect(
        AssistantTtsServiceImpl.pickArabicVoice(<dynamic>[
          <String, String>{'name': 'en voice', 'locale': 'en-US'},
        ]),
        isNull,
      );
    });

    test('نتيجة setLanguage: أكواد أندرويد وiOS', () {
      expect(
        AssistantTtsServiceImpl.isSetLanguageSuccess(0, isAndroid: true),
        isTrue,
      );
      expect(
        AssistantTtsServiceImpl.isSetLanguageSuccess(-2, isAndroid: true),
        isFalse,
      );
      expect(
        AssistantTtsServiceImpl.isSetLanguageSuccess(1, isAndroid: false),
        isTrue,
      );
      expect(
        AssistantTtsServiceImpl.isSetLanguageSuccess(0, isAndroid: false),
        isFalse,
      );
    });

    test('سرعة الكلام بتتقيّد بحدود آمنة', () async {
      await service.setSpeechRate(5.0);
      expect(await service.speechRate(), 1.0);
      await service.setSpeechRate(0.0);
      expect(await service.speechRate(), 0.1);
    });
  });
}
