import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/app/services/data_refresh_manager.dart';
import 'package:mizan/domain/model/raas/egyptian_phone.dart';
import 'package:mizan/domain/model/raas/telegram_link.dart';

void main() {
  group('رقم الموبايل المصري', () {
    test('أرقام الشبكات الأربعة صحيحة', () {
      expect(isValidEgyptianMobile('01001234567'), isTrue);
      expect(isValidEgyptianMobile('01112345678'), isTrue);
      expect(isValidEgyptianMobile('01223456789'), isTrue);
      expect(isValidEgyptianMobile('01553456789'), isTrue);
    });

    test('كود الدولة والمسافات والأرقام العربية بتتطبع', () {
      expect(normalizeEgyptianPhone('+20 100 123 4567'), '01001234567');
      expect(normalizeEgyptianPhone('00201001234567'), '01001234567');
      expect(isValidEgyptianMobile('٠١٠٠١٢٣٤٥٦٧'), isTrue);
    });

    test('أرقام غلط مرفوضة', () {
      expect(isValidEgyptianMobile('01301234567'), isFalse);
      expect(isValidEgyptianMobile('0100123456'), isFalse);
      expect(isValidEgyptianMobile('010012345678'), isFalse);
      expect(isValidEgyptianMobile('0223456789'), isFalse);
      expect(isValidEgyptianMobile(''), isFalse);
    });
  });

  group('ربط تيليجرام العميل', () {
    test('قراءة عقد POST: لينك وانتهاء', () {
      final TelegramLinkStatus status = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'deepLink': 'https://t.me/mizan_bot?start=abc',
            'expiresAt': '2027-01-01T00:00:00Z',
          },
        },
        localPhone: '01001234567',
      );
      expect(status.deepLink, 'https://t.me/mizan_bot?start=abc');
      expect(status.expiresAt, isNotNull);
      // صحة الرقم اتحسبت محلياً لأن الباك إند ما بعتهاش.
      expect(status.phoneValid, isTrue);
      expect(status.canSend, isFalse);
    });

    test('قراءة عقد GET وقاعدة الإرسال الصارمة', () {
      final TelegramLinkStatus ready = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'linked': true,
            'consent': true,
            'phoneValid': true,
          },
        },
      );
      expect(ready.canSend, isTrue);

      final TelegramLinkStatus noConsent = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'linked': true,
            'consent': false,
            'phoneValid': true,
          },
        },
      );
      expect(noConsent.canSend, isFalse);
    });

    test('عقد الباك إند الفعلي: حالة GET كاملة', () {
      final TelegramLinkStatus status = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'hasValidPhone': true,
            'isTelegramLinked': true,
            'consentActive': true,
            'canSendTelegram': true,
            'canSendEmail': false,
            'blockReasons': <String>['email_missing'],
          },
        },
      );
      expect(status.linked, isTrue);
      expect(status.consent, isTrue);
      expect(status.phoneValid, isTrue);
      expect(status.canSend, isTrue);
      expect(status.canSendEmail, isFalse);
      expect(status.blockReasons, <String>['email_missing']);
    });

    test('حكم السيرفر canSendTelegram بيغلب الحساب المحلي', () {
      // مربوط وموافق ورقم صحيح، بس السيرفر مانع (منع تواصل مثلاً).
      final TelegramLinkStatus status = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'hasValidPhone': true,
            'isTelegramLinked': true,
            'consentActive': true,
            'canSendTelegram': false,
            'canSendEmail': true,
            'blockReasons': <String>['do_not_contact'],
          },
        },
      );
      expect(status.canSend, isFalse);
      expect(status.canSendEmail, isTrue);
    });

    test('عقد إنشاء اللينك الفعلي: qrPayload وinstructions', () {
      final TelegramLinkStatus status = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'deepLink': 'https://t.me/mizan_bot?start=tok',
            'qrPayload': 'https://t.me/mizan_bot?start=tok',
            'expiresAt': '2027-01-01T00:00:00Z',
            'instructions': 'افتح اللينك ودوس Start',
          },
        },
        localPhone: '01001234567',
      );
      expect(status.qrData, 'https://t.me/mizan_bot?start=tok');
      expect(status.instructions, 'افتح اللينك ودوس Start');
      expect(status.hasUsableLink, isTrue);
      expect(status.canSend, isFalse);
    });

    test('رد DELETE بيصفّر الربط والموافقة عند الدمج', () {
      final TelegramLinkStatus before = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'hasValidPhone': true,
            'isTelegramLinked': true,
            'consentActive': true,
            'canSendTelegram': true,
            'canSendEmail': false,
            'blockReasons': <String>[],
          },
        },
      );
      final TelegramLinkStatus revoked = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'hasValidPhone': true,
            'isTelegramLinked': false,
            'consentActive': false,
            'canSendTelegram': false,
            'canSendEmail': false,
            'blockReasons': <String>['telegram_not_linked'],
          },
        },
      );
      final TelegramLinkStatus merged = before.mergedWith(revoked);
      expect(merged.linked, isFalse);
      expect(merged.consent, isFalse);
      expect(merged.canSend, isFalse);
    });

    test('مفاتيح بديلة في العقد ما تكسرش القراءة', () {
      final TelegramLinkStatus status = telegramLinkFromJson(
        <String, dynamic>{
          'data': <String, dynamic>{
            'isLinked': 'true',
            'optedIn': 1,
            'link': 'https://t.me/mizan_bot?start=x',
          },
        },
        localPhone: '123',
      );
      expect(status.linked, isTrue);
      expect(status.consent, isTrue);
      expect(status.phoneValid, isFalse);
      expect(status.canSend, isFalse);
    });

    test('لينك منتهي مش قابل للاستخدام', () {
      final TelegramLinkStatus status = TelegramLinkStatus(
        deepLink: 'https://t.me/mizan_bot?start=old',
        expiresAt: DateTime.now().subtract(const Duration(hours: 1)),
      );
      expect(status.linkExpired, isTrue);
      expect(status.hasUsableLink, isFalse);
    });

    test('غياب الـ endpoint بيتميز عن باقي الأخطاء', () {
      expect(isTelegramEndpointMissing(404), isTrue);
      expect(isTelegramEndpointMissing(501), isTrue);
      expect(isTelegramEndpointMissing(500), isFalse);
      expect(isTelegramEndpointMissing(401), isFalse);
    });
  });

  group('DataRefreshManager — تحديث فوري', () {
    test('notifyAllChanged بيوصل لكل النطاقات', () async {
      final DataRefreshManager manager = DataRefreshManager();
      final List<DataDomain> received = <DataDomain>[];
      for (final DataDomain domain in DataDomain.values) {
        manager.onChanged(domain).listen((_) => received.add(domain));
      }
      manager.notifyAllChanged();
      await Future<void>.delayed(Duration.zero);
      expect(received.toSet(), DataDomain.values.toSet());
      manager.dispose();
    });

    test('إشعار المعاملات ما يلمسش العملاء', () async {
      final DataRefreshManager manager = DataRefreshManager();
      int contacts = 0;
      int transactions = 0;
      manager
          .onChanged(DataDomain.contacts)
          .listen((_) => contacts++);
      manager
          .onTransactionsChanged
          .listen((_) => transactions++);
      manager.notifyTransactionAndInstallmentsChanged();
      await Future<void>.delayed(Duration.zero);
      expect(transactions, 1);
      expect(contacts, 0);
      manager.dispose();
    });

    test('debounce بيجمع دفعة إشعارات في تحديث واحد', () async {
      final DataRefreshManager manager = DataRefreshManager();
      int count = 0;
      manager
          .onChangedDebounced(DataDomain.installments)
          .listen((_) => count++);
      manager.notifyChanged(DataDomain.installments);
      manager.notifyChanged(DataDomain.installments);
      manager.notifyChanged(DataDomain.installments);
      await Future<void>.delayed(const Duration(milliseconds: 450));
      expect(count, 1);
      manager.dispose();
    });
  });
}
