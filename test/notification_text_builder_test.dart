import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/app/services/notification_text_builder.dart';

void main() {
  group('NotificationTextBuilder.formatAmount', () {
    test('فواصل آلاف وكسور عند الحاجة بس', () {
      expect(NotificationTextBuilder.formatAmount(500), '500');
      expect(NotificationTextBuilder.formatAmount(2500), '2,500');
      expect(NotificationTextBuilder.formatAmount(12500), '12,500');
      expect(NotificationTextBuilder.formatAmount(1250.5), '1,250.5');
      expect(NotificationTextBuilder.formatAmount(1250.75), '1,250.75');
      expect(NotificationTextBuilder.amountWithCurrency(2500), '2,500 جنيه');
    });
  });

  group('NotificationTextBuilder.importedPayment', () {
    test('وارد: العنوان فعل + اسم + مبلغ، والمتن خطوة تأكيد واحدة', () {
      final ({String title, String body}) text =
          NotificationTextBuilder.importedPayment(
            amount: 12500,
            provider: 'VodafoneCash',
            senderName: 'أحمد محمد',
          );
      expect(text.title, 'وصل تحويل من أحمد محمد: 12,500 جنيه');
      expect(text.body, contains('فودافون كاش'));
      expect(text.body, contains('لسه ما اتسجلش'));
      expect(text.body, contains('تأكد تسجيله'));
    });

    test('وارد من غير اسم، وصادر من غير ما يقول وصل', () {
      final ({String title, String body}) incoming =
          NotificationTextBuilder.importedPayment(
            amount: 500,
            provider: 'Fawry',
          );
      expect(incoming.title, 'وصل تحويل: 500 جنيه');
      expect(incoming.body, contains('فوري'));

      final ({String title, String body}) outgoing =
          NotificationTextBuilder.importedPayment(
            amount: 500,
            provider: 'Bank',
            direction: 'Outgoing',
          );
      expect(outgoing.title, 'طلع تحويل: 500 جنيه');
      expect(outgoing.body, contains('طلع من البنك'));
    });
  });

  group('NotificationTextBuilder.resolveBackendText', () {
    test('نص الباك إند بيعدي كما هو', () {
      final ({String title, String body}) text =
          NotificationTextBuilder.resolveBackendText(
            title: 'قسط أحمد مستحق النهاردة: 2,500 جنيه',
            body: 'افتح التذكيرات وابعتله واتساب.',
          );
      expect(text.title, 'قسط أحمد مستحق النهاردة: 2,500 جنيه');
      expect(text.body, 'افتح التذكيرات وابعتله واتساب.');
    });

    test('البديل المحلي بس عند غياب النص', () {
      final ({String title, String body}) empty =
          NotificationTextBuilder.resolveBackendText(title: '  ', body: null);
      expect(empty.title, NotificationTextBuilder.fallbackTitle);
      expect(empty.body, NotificationTextBuilder.fallbackBody);

      final ({String title, String body}) titleOnly =
          NotificationTextBuilder.resolveBackendText(title: 'تنبيه', body: '');
      expect(titleOnly.title, 'تنبيه');
      expect(titleOnly.body, '');
    });
  });

  group('NotificationTextBuilder.whatsAppReminderFallback', () {
    test('متأخر: اسم + مبلغ منسق + أيام بصيغة سليمة + خطوة جاية', () {
      final String message =
          NotificationTextBuilder.whatsAppReminderFallback(
            contactName: 'أحمد',
            amount: 2500,
            daysOverdue: 3,
          );
      expect(message, contains('أهلاً أحمد،'));
      expect(message, contains('قسطك 2,500 جنيه متأخر 3 أيام'));
      expect(message, contains('تأكيد الدفع'));
    });

    test('مستحق النهاردة/بكرة من تاريخ الاستحقاق، من غير ISO', () {
      final DateTime now = DateTime(2026, 12, 17);
      final String today =
          NotificationTextBuilder.whatsAppReminderFallback(
            contactName: '',
            amount: 500,
            daysOverdue: 0,
            dueDate: DateTime(2026, 12, 17),
            now: now,
          );
      expect(today, contains('أهلاً بيك،'));
      expect(today, contains('مستحق النهاردة'));
      expect(today, isNot(contains('2026-12-17')));

      final String tomorrow =
          NotificationTextBuilder.whatsAppReminderFallback(
            contactName: 'سارة',
            amount: 500,
            daysOverdue: 0,
            dueDate: DateTime(2026, 12, 18),
            now: now,
          );
      expect(tomorrow, contains('مستحق بكرة'));
    });
  });

  group('NotificationTextBuilder.daysLabel', () {
    test('صيغ الأيام', () {
      expect(NotificationTextBuilder.daysLabel(1), 'يوم');
      expect(NotificationTextBuilder.daysLabel(2), 'يومين');
      expect(NotificationTextBuilder.daysLabel(6), '6 أيام');
      expect(NotificationTextBuilder.daysLabel(15), '15 يوم');
    });
  });
}
