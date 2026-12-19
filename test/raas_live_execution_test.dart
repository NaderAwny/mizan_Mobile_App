import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/domain/model/raas/agent_step.dart';
import 'package:mizan/presentation/live_execution/live_execution_logic.dart';

void main() {
  group('parseFinancialDraft', () {
    test('يستخرج الاسم والمبلغ من ملخص العملية', () {
      final LiveFinancialDraft draft =
          parseFinancialDraft('بيع للعميل أحمد محمود بمبلغ 1,500 جنيه');
      expect(draft.customerName, 'أحمد محمود');
      expect(draft.amount, 1500);
    });

    test('أرقام عربية', () {
      final LiveFinancialDraft draft =
          parseFinancialDraft('تسجيل عملية بمبلغ ٧٥٠ جنيه');
      expect(draft.amount, 750);
    });

    test('من غير مبلغ يرجع null', () {
      expect(parseFinancialDraft('عملية بيع جديدة').amount, isNull);
    });
  });

  group('buildLivePlan', () {
    test('خطة مالية كاملة ببوابة تأكيد في الآخر', () {
      final List<LiveStep> plan = buildLivePlan(
        backendSteps: const <AgentStep>[
          AgentStep(title: 'فهم الطلب', agent: 'المدير', status: AgentStepStatus.done),
        ],
        hasPendingFinancialAction: true,
        draft: LiveFinancialDraft(customerName: 'أحمد', amount: 500),
      );
      expect(plan.first.kind, LiveStepKind.backendStep);
      expect(plan.first.status, LiveStepStatus.done);
      expect(plan.last.kind, LiveStepKind.awaitConfirm);
      expect(
        plan.map((LiveStep s) => s.kind),
        containsAllInOrder(<LiveStepKind>[
          LiveStepKind.openCustomers,
          LiveStepKind.typeCustomer,
          LiveStepKind.openTransactions,
          LiveStepKind.typeAmount,
          LiveStepKind.typeDateTime,
          LiveStepKind.awaitConfirm,
        ]),
      );
    });

    test('من غير عملية مالية: خطوات الباك إند بس', () {
      final List<LiveStep> plan = buildLivePlan(
        backendSteps: const <AgentStep>[AgentStep(title: 'بحث')],
        hasPendingFinancialAction: false,
        draft: LiveFinancialDraft(),
      );
      expect(plan.length, 1);
    });
  });

  group('LiveExecutionMachine', () {
    LiveExecutionMachine machine() => LiveExecutionMachine(
          steps: buildLivePlan(
            backendSteps: const <AgentStep>[],
            hasPendingFinancialAction: true,
            draft: LiveFinancialDraft(customerName: 'أحمد', amount: 500),
          ),
        ).start();

    test('بيقف عند بوابة التأكيد ومبيعديش لوحده', () {
      LiveExecutionMachine m = machine();
      for (int i = 0; i < 10; i++) {
        m = m.advance();
      }
      expect(m.awaitingConfirmation, isTrue);
      expect(m.isFinished, isFalse);
    });

    test('التأكيد بيعدي البوابة ويخلص', () {
      LiveExecutionMachine m = machine();
      for (int i = 0; i < 10; i++) {
        m = m.advance();
      }
      m = m.confirmFinancial();
      expect(m.isFinished, isTrue);
    });

    test('إيقاف مؤقت بيمنع التقدم، والاستئناف بيعلّم التعديل', () {
      LiveExecutionMachine m = machine().pause();
      final int index = m.currentIndex;
      m = m.advance();
      expect(m.currentIndex, index);
      m = m.resume(edited: true);
      expect(m.edited, isTrue);
      m = m.advance();
      expect(m.currentIndex, index + 1);
    });

    test('إلغاء بيوقف كل حاجة', () {
      final LiveExecutionMachine m = machine().cancel();
      expect(m.isActive, isFalse);
    });
  });

  group('extractAgentSteps', () {
    test('بيقرأ الخطوات من payload', () {
      final List<AgentStep> steps = extractAgentSteps(<String, dynamic>{
        'steps': <Map<String, String>>[
          <String, String>{'title': 'تحصيل', 'agent': 'collections', 'status': 'running'},
          <String, String>{'title': '', 'agent': 'x', 'status': 'done'},
        ],
      });
      expect(steps.length, 1);
      expect(steps.first.status, AgentStepStatus.running);
    });

    test('payload من غير خطوات يرجع فاضي', () {
      expect(extractAgentSteps(null), isEmpty);
      expect(extractAgentSteps(<String, dynamic>{'balance': 5}), isEmpty);
    });
  });
}
