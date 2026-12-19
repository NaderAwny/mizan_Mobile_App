import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/data/mapper/raas/raas_mapper.dart';
import 'package:mizan/domain/model/raas/team_overview.dart';

void main() {
  group('teamOverviewFromJson', () {
    test('بيقرأ العقد ويسد الناقص لخمسة وكلاء', () {
      final TeamOverview overview = teamOverviewFromJson(<String, dynamic>{
        'data': <String, dynamic>{
          'agents': <Map<String, dynamic>>[
            <String, dynamic>{
              'key': 'collections',
              'name': 'التحصيل',
              'description': 'بيتابع المتأخر',
              'status': 'working',
              'lastActivity': '2026-12-19T08:00:00Z',
            },
          ],
          'morningReport': <String, dynamic>{'collectedAmount': 2500},
          'weeklyValue': <String, dynamic>{'hoursSaved': 6},
          'mode': 'autopilot',
        },
      });
      expect(overview.fiveAgents.length, 5);
      expect(overview.fiveAgents.first.isWorking, isTrue);
      expect(overview.mode, TeamMode.autopilot);
      expect(overview.morningReport['collectedAmount'], 2500);
    });

    test('رد فاضي: خمسة وكلاء في الانتظار ووضع مساعد', () {
      final TeamOverview overview =
          teamOverviewFromJson(const <String, dynamic>{});
      expect(overview.fiveAgents.length, 5);
      expect(overview.mode, TeamMode.assistant);
    });
  });

  group('report formatting', () {
    test('تسميات عربية وتجميع آلاف', () {
      expect(reportLabel('collectedAmount'), 'اتحصّل');
      expect(reportValueText(1500000), '1,500,000');
      expect(reportValueText(null), '—');
    });
  });

  group('AutopilotLimits', () {
    test('فوق الحد يحتاج تأكيد', () {
      const AutopilotLimits limits =
          AutopilotLimits(maxPerAction: 1000, maxPerDay: 5000);
      expect(limits.needsConfirmation(500, 0), isFalse);
      expect(limits.needsConfirmation(1500, 0), isTrue);
      expect(limits.needsConfirmation(500, 4800), isTrue);
    });
  });
}
