import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/data/mapper/raas/raas_mapper.dart';
import 'package:mizan/domain/model/raas/ledger_scan.dart';

void main() {
  group('ledgerLinesFromJson', () {
    test('بيقرأ عقد الباك إند ويوحّد الثقة', () {
      final List<LedgerLine> lines = ledgerLinesFromJson(<String, dynamic>{
        'data': <String, dynamic>{
          'lines': <Map<String, dynamic>>[
            <String, dynamic>{
              'customerName': 'أحمد',
              'phoneNumber': '01001234567',
              'operationType': 'Sale',
              'amount': 3000,
              'installmentsCount': 3,
              'installmentAmount': 1000,
              'dueDate': '2027-01-15T00:00:00Z',
              'isOverdue': true,
              'confidence': 55,
              'note': 'صفحة ٤',
            },
          ],
        },
      });
      expect(lines.length, 1);
      expect(lines.first.confidence, 0.55);
      expect(lines.first.isLowConfidence, isTrue);
      expect(lines.first.isOverdue, isTrue);
      expect(lines.first.operationType, LedgerOperationType.sale);
      expect(lines.first.followUpEnabled, isTrue);
      expect(lines.first.isValid, isTrue);
    });
  });

  group('LedgerLine', () {
    test('الإجمالي بيتحسب من القسط لو المبلغ ناقص', () {
      const LedgerLine line = LedgerLine(
        id: '1',
        customerName: 'أحمد',
        operationType: LedgerOperationType.sale,
        installmentsCount: 4,
        installmentAmount: 250,
      );
      expect(line.effectiveAmount, 1000);
      expect(line.isValid, isTrue);
    });

    test('سطر ناقص الاسم أو المبلغ غير صالح', () {
      expect(const LedgerLine(id: '1', amount: 100).isValid, isFalse);
      expect(
        const LedgerLine(id: '2', customerName: 'أحمد').isValid,
        isFalse,
      );
    });
  });

  group('canRegisterLedger — بوابة المراجعة', () {
    const List<LedgerLine> valid = <LedgerLine>[
      LedgerLine(
        id: '1',
        customerName: 'أحمد',
        operationType: LedgerOperationType.sale,
        amount: 100,
      ),
    ];

    test('مقفول من غير تأكيد مراجعة', () {
      expect(
        canRegisterLedger(
          lines: valid,
          reviewConfirmed: false,
          isRegistering: false,
        ),
        isFalse,
      );
    });

    test('بيفتح بعد التأكيد وكل السطور صالحة', () {
      expect(
        canRegisterLedger(
          lines: valid,
          reviewConfirmed: true,
          isRegistering: false,
        ),
        isTrue,
      );
    });

    test('سطر واحد غير صالح يقفل الكل', () {
      expect(
        canRegisterLedger(
          lines: const <LedgerLine>[
            LedgerLine(
              id: '1',
              customerName: 'أحمد',
              operationType: LedgerOperationType.sale,
              amount: 100,
            ),
            LedgerLine(id: '2', amount: 50),
          ],
          reviewConfirmed: true,
          isRegistering: false,
        ),
        isFalse,
      );
    });

    test('أثناء التسجيل مقفول', () {
      expect(
        canRegisterLedger(
          lines: valid,
          reviewConfirmed: true,
          isRegistering: true,
        ),
        isFalse,
      );
    });
  });

  group('تحقق صارم من سطر الدفتر', () {
    LedgerLine base({
      LedgerOperationType type = LedgerOperationType.sale,
      String phone = '',
      bool followUp = false,
      double amount = 500,
    }) {
      return LedgerLine(
        id: 'x',
        customerName: 'أحمد',
        operationType: type,
        phoneNumber: phone,
        followUpEnabled: followUp,
        amount: amount,
      );
    }

    test('من غير نوع عملية السطر ما يتسجلش', () {
      final LedgerLine line = base(type: LedgerOperationType.unknown);
      expect(line.isValid, isFalse);
      expect(line.issues, contains(LedgerIssue.missingType));
    });

    test('مبلغ صفر أو سالب مرفوض', () {
      expect(base(amount: 0).issues, contains(LedgerIssue.invalidAmount));
      expect(base(amount: -5).isValid, isFalse);
    });

    test('متابعة مفعّلة من غير رقم تقفل السطر', () {
      final LedgerLine line = base(followUp: true);
      expect(line.issues, contains(LedgerIssue.missingPhoneForFollowUp));
    });

    test('رقم غلط يقفل السطر حتى لو المتابعة مقفولة', () {
      final LedgerLine line = base(phone: '12345');
      expect(line.issues, contains(LedgerIssue.invalidPhone));
    });

    test('رقم مصري صحيح مع متابعة يعدي', () {
      expect(base(phone: '01001234567', followUp: true).isValid, isTrue);
      expect(base(phone: '+20 100 123 4567', followUp: true).isValid, isTrue);
    });

    test('من غير رقم ومن غير متابعة يتسجل عادي', () {
      expect(base().isValid, isTrue);
    });

    test('نوع العملية بيقرأ عربي وإنجليزي', () {
      expect(LedgerOperationType.fromRaw('بيع'), LedgerOperationType.sale);
      expect(
        LedgerOperationType.fromRaw('Purchase'),
        LedgerOperationType.purchase,
      );
      expect(LedgerOperationType.fromRaw(''), LedgerOperationType.unknown);
      expect(LedgerOperationType.fromRaw('حاجة تانية'),
          LedgerOperationType.unknown);
    });

    test('parseLedgerNumber بيقرأ أرقام عربية وفواصل', () {
      expect(parseLedgerNumber('١٬٥٠٠'), 1500);
      expect(parseLedgerNumber('2,750.5'), 2750.5);
      expect(parseLedgerNumber('abc'), isNull);
      expect(parseLedgerNumber(''), isNull);
    });
  });
}
