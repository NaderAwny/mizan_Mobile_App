import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/app/services/payment_notification_parser.dart';

void main() {
  const PaymentNotificationParser parser = PaymentNotificationParser();
  final DateTime at = DateTime(2026, 12, 17, 10, 30);

  group('PaymentNotificationParser', () {
    test('فودافون كاش: استلام بمبلغ واسم ورقم عملية', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'فودافون كاش',
        body:
            'تم استلام مبلغ 500 جنيه من أحمد محمد. رقم العملية: 123456789. رصيدك الحالي 2,000 جنيه',
        providerHint: 'VodafoneCash',
        occurredAt: at,
      );

      expect(result, isNotNull);
      expect(result!.provider, 'VodafoneCash');
      expect(result.amount, 500);
      expect(result.direction, 'Incoming');
      expect(result.senderName, contains('أحمد محمد'));
      expect(result.externalReference, '123456789');
      expect(result.confidence, greaterThanOrEqualTo(0.65));
    });

    test('إنستاباي إنجليزي: received EGP with reference', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'InstaPay',
        body:
            'You received EGP 1,250.50 from Ahmed Mohamed. Reference: IPN98765',
        providerHint: 'InstaPay',
        occurredAt: at,
      );

      expect(result, isNotNull);
      expect(result!.amount, 1250.50);
      expect(result.direction, 'Incoming');
      expect(result.externalReference, 'IPN98765');
    });

    test('أرقام عربية وفواصل آلاف', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'فودافون كاش',
        body: 'استلمت ١٬٥٠٠ جنيه من محمود علي رقم 01012345678',
        providerHint: 'VodafoneCash',
        occurredAt: at,
      );

      expect(result, isNotNull);
      expect(result!.amount, 1500);
      expect(result.senderPhone, '01012345678');
    });

    test('تحويل صادر', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'إنستاباي',
        body: 'تم تحويل مبلغ 750 جنيه إلى سعيد حسن بنجاح',
        providerHint: 'InstaPay',
        occurredAt: at,
      );

      expect(result, isNotNull);
      expect(result!.direction, 'Outgoing');
      expect(result.amount, 750);
    });

    test('OTP بيترفض حتى لو فيه مبلغ', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'فودافون كاش',
        body:
            'رمز التحقق الخاص بك هو 482910 لتحويل 500 جنيه. لا تشارك هذا الرمز مع أي شخص',
        providerHint: 'VodafoneCash',
        occurredAt: at,
      );

      expect(result, isNull);
    });

    test('إشعار رصيد بس من غير عملية بيترفض', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'فودافون كاش',
        body: 'رصيدك الحالي 2,000 جنيه',
        providerHint: 'VodafoneCash',
        occurredAt: at,
      );

      expect(result, isNull);
    });

    test('اتجاه ملتبس بيترفض بدل التخمين', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'InstaPay',
        body: 'Received and sent EGP 500 in one notification',
        providerHint: 'InstaPay',
        occurredAt: at,
      );

      expect(result, isNull);
    });

    test('نص مشارك: المزود بيُستنتج من النص', () {
      final ParsedImportedPayment? result = parser.parse(
        title: '',
        body: 'فودافون كاش: تم استلام 300 جنيه من كريم سامي',
        occurredAt: at,
      );

      expect(result, isNotNull);
      expect(result!.provider, 'VodafoneCash');
      expect(result.amount, 300);
    });

    test('نص من غير مزود معروف بيترفض', () {
      final ParsedImportedPayment? result = parser.parse(
        title: '',
        body: 'تم استلام 300 جنيه من كريم سامي',
        occurredAt: at,
      );

      expect(result, isNull);
    });

    test('إشعار غير مالي بيترفض', () {
      final ParsedImportedPayment? result = parser.parse(
        title: 'فودافون كاش',
        body: 'عرض جديد: اشحن دلوقتي وخد ضعف الباقة',
        providerHint: 'VodafoneCash',
        occurredAt: at,
      );

      expect(result, isNull);
    });
  });
}
