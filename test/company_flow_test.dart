import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mizan/presentation/assistant/ux/assistant_steps.dart';
import 'package:mizan/presentation/company_flow/company_flow_models.dart';
import 'package:mizan/presentation/company_flow/company_flow_service.dart';
import 'package:mizan/presentation/company_flow/company_models.dart';

class _FakeAdapter implements HttpClientAdapter {
  final List<RequestOptions> requests = <RequestOptions>[];
  final Map<String, Object?> responses;

  _FakeAdapter(this.responses);

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final Object? body = responses['${options.method} ${options.path}'];
    return ResponseBody.fromString(
      jsonEncode(<String, dynamic>{'success': true, 'data': body}),
      200,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  group('قوالب الفلو', () {
    test('القوالب الجاهزة مربوطة وصالحة', () {
      for (final CompanyFlowDefinition flow in <CompanyFlowDefinition>[
        CompanyFlowDefinition.collectTemplate(),
        CompanyFlowDefinition.remindBeforeTemplate(),
        CompanyFlowDefinition.reviveTemplate(),
        CompanyFlowDefinition.weeklySummaryTemplate(),
      ]) {
        expect(flow.nodes, isNotEmpty);
        expect(flow.edges.length, flow.nodes.length - 1);
        for (final CompanyFlowNode n in flow.nodes) {
          expect(CompanyFlowNodeType.all, contains(n.type));
        }
        final CompanyFlowDefinition? roundTrip =
            CompanyFlowDefinition.tryParse(flow.encode());
        expect(roundTrip?.name, flow.name);
        expect(roundTrip?.nodes.length, flow.nodes.length);
      }
    });

    test('من الصفر فاضي ويتقبل في التحليل', () {
      final CompanyFlowDefinition blank = CompanyFlowDefinition.blank();
      expect(blank.nodes, isEmpty);
      expect(CompanyFlowDefinition.tryParse(blank.encode())?.nodes, isEmpty);
    });
  });

  group('تحليل بيانات الشركة بصدق', () {
    test('لوحة بدون أرقام لا تخترع نتيجة', () {
      final CompanyDashboard d = CompanyDashboard.parse(<String, dynamic>{});
      expect(d.resultEgp, isNull);
      expect(d.running, isNull);
      expect(d.pendingApprovals, isNull);
    });

    test('لوحة كاملة وحالة قنوات', () {
      final CompanyDashboard d = CompanyDashboard.parse(<String, dynamic>{
        'running': true,
        'resultEgp': 1250,
        'pendingApprovals': 2,
        'channels': <String, dynamic>{'telegram': false, 'firebase': true},
      });
      expect(d.running, isTrue);
      expect(d.resultEgp, 1250);
      expect(d.pendingApprovals, 2);
      expect(d.channels['telegram'], isFalse);
    });

    test('Telegram لا تعتبر مفعلة إلا بتأكيد صريح', () {
      expect(
        TelegramStatus.parse(<String, dynamic>{'botConfigured': true}).isActive,
        isFalse,
      );
      expect(
        TelegramStatus.parse(<String, dynamic>{
          'botConfigured': true,
          'ownerLinked': true,
        }).isActive,
        isTrue,
      );
      expect(TelegramStatus.parse(null).isActive, isFalse);
    });

    test('رد شات الفلو يطبق الفلو الراجع ويبين Gemini', () {
      final CompanyChatResult r = CompanyChatResult.parse(<String, dynamic>{
        'reply': 'ضفت خطوة',
        'explanation': 'هيمشي كده',
        'usedGemini': true,
        'flow': CompanyFlowDefinition.remindBeforeTemplate().toJson(),
      });
      expect(r.usedGemini, isTrue);
      expect(r.flow?.name, 'فكّر قبل الميعاد');
    });
  });

  group('خطوات يا ميزان', () {
    test('خطوات وحالات وسؤال ناقص', () {
      final AssistantPlan plan = AssistantPlan.parse(<String, dynamic>{
        'steps': <dynamic>[
          <String, dynamic>{'title': 'إضافة عميل', 'status': 'done'},
          <String, dynamic>{
            'title': 'إضافة قسط',
            'status': 'waiting_input',
          },
        ],
        'missingQuestion': 'رقم موبايل العميل إيه؟',
      });
      expect(plan.steps.length, 2);
      expect(plan.steps.first.statusLabel, 'خلصت');
      expect(plan.steps.last.statusLabel, 'مستنية ردك');
      expect(plan.missingQuestion, contains('موبايل'));
    });

    test('رد قديم بدون خطوات لا يكسر شيئًا', () {
      expect(AssistantPlan.parse(<String, dynamic>{'items': <dynamic>[]}).isEmpty, isTrue);
      expect(AssistantPlan.parse(null).isEmpty, isTrue);
      expect(AssistantPlan.parse('نص').isEmpty, isTrue);
    });
  });

  group('عقود API الشركة', () {
    test('شات وتحويلة وموافقة وإيقاف يروحوا للمسارات الصح', () async {
      final _FakeAdapter adapter = _FakeAdapter(<String, Object?>{
        'POST /api/company-flow/chat': <String, dynamic>{
          'reply': 'تمام',
          'usedGemini': false,
          'flow': CompanyFlowDefinition.collectTemplate().toJson(),
        },
        'POST /api/company/transfers': <String, dynamic>{'id': 't1'},
        'POST /api/company/approvals/a1/approve': <String, dynamic>{},
        'POST /api/company/stop-all': <String, dynamic>{},
        'POST /api/customer-card/links': <String, dynamic>{
          'token': 'tok',
          'url': 'https://example.test/card/tok',
          'qrPayload': 'https://example.test/card/tok',
        },
        'POST /api/telegram/link-code': <String, dynamic>{
          'code': '123',
          'deepLink': 'https://t.me/bot?start=123',
          'qrPayload': 'https://t.me/bot?start=123',
        },
      });
      final Dio dio = Dio()..httpClientAdapter = adapter;
      final CompanyFlowService service = CompanyFlowService(dio);

      final CompanyChatResult chat = await service.chat(
        'كمّل على الفلو',
        CompanyFlowDefinition.collectTemplate(),
      );
      expect(chat.reply, 'تمام');
      expect(chat.flow, isNotNull);

      await service.submitTransfer(
        amount: 500,
        senderName: 'عميل',
        channel: 'instapay',
        reference: 'ref1',
      );
      await service.approve('a1');
      await service.stopAll();
      final CustomerCardLink card = await service.createCustomerCardLink('c1');
      expect(card.qrData, contains('/card/'));
      final TelegramLinkCode tg =
          await service.telegramLinkCode(contactId: 'c1');
      expect(tg.code, '123');

      final List<String> paths = adapter.requests
          .map((RequestOptions r) => '${r.method} ${r.path}')
          .toList();
      expect(paths, contains('POST /api/company-flow/chat'));
      expect(paths, contains('POST /api/company/transfers'));
      expect(paths, contains('POST /api/company/approvals/a1/approve'));
      expect(paths, contains('POST /api/company/stop-all'));

      final RequestOptions transfer = adapter.requests.firstWhere(
        (RequestOptions r) => r.path == '/api/company/transfers',
      );
      final Map<String, dynamic> data =
          Map<String, dynamic>.from(transfer.data as Map<dynamic, dynamic>);
      expect(data['amount'], 500);
      expect(data['channel'], 'instapay');
    });
  });
}
