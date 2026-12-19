import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'company_flow_models.dart';
import 'company_models.dart';

/// خدمة شركة ميزان: الفلو + اللوحة + النشاط + الموافقات + الاقتراحات
/// + القنوات (كارت العميل/Telegram) + صندوق التحويلات اليدوي.
/// كل خطأ شبكة/سيرفر يطلع كما هو عشان الواجهة تقول الحقيقة ولا تدّعي نجاحًا.
class CompanyFlowService {
  final Dio _dio;

  CompanyFlowService(this._dio);

  static const String _localKey = 'company_flow_definition_v1';

  // ── الفلو ──────────────────────────────────────────────────────────────
  Future<CompanyFlowDefinition?> fetchFlow() async {
    final Response<dynamic> response = await _dio.get<dynamic>(
      '/api/company-flow',
      options: Options(
        validateStatus: (int? status) =>
            status != null && (status < 300 || status == 404),
      ),
    );
    if (response.statusCode == 404 || response.data == null) return null;
    return CompanyFlowDefinition.tryParse(_unwrap(response.data));
  }

  Future<void> saveFlow(CompanyFlowDefinition flow) async {
    await _saveLocal(flow);
    await _dio.put<dynamic>('/api/company-flow', data: flow.toJson());
  }

  Future<CompanyFlowDryRunResult> dryRun(CompanyFlowDefinition flow) async {
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/api/company-flow/dry-run',
      data: flow.toJson(),
    );
    return CompanyFlowDryRunResult.parse(_unwrap(response.data));
  }

  /// شات الوكيل تحت اللوحة فقط. يرجع الفلو المعدّل لتطبيقه مرئيًا.
  Future<CompanyChatResult> chat(String message, CompanyFlowDefinition flow) async {
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/api/company-flow/chat',
      data: <String, dynamic>{'message': message, 'flow': flow.toJson()},
    );
    return CompanyChatResult.parse(_unwrap(response.data));
  }

  Future<List<CompanyTemplate>> templates() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/company/templates');
    return asMapList(_unwrap(response.data))
        .map(CompanyTemplate.parse)
        .where((CompanyTemplate t) => t.name.isNotEmpty)
        .toList();
  }

  // ── الشركة ─────────────────────────────────────────────────────────────
  Future<CompanyDashboard> dashboard() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/company/dashboard');
    return CompanyDashboard.parse(_unwrap(response.data));
  }

  Future<List<CompanyActivityItem>> activity() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/company/activity');
    return asMapList(_unwrap(response.data))
        .map(CompanyActivityItem.parse)
        .where((CompanyActivityItem a) => a.title.isNotEmpty)
        .toList();
  }

  Future<List<CompanyApproval>> approvals() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/company/approvals');
    return asMapList(_unwrap(response.data))
        .map(CompanyApproval.parse)
        .where((CompanyApproval a) => a.id.isNotEmpty)
        .toList();
  }

  Future<void> approve(String id) async {
    await _dio.post<dynamic>('/api/company/approvals/$id/approve');
  }

  Future<void> reject(String id) async {
    await _dio.post<dynamic>('/api/company/approvals/$id/reject');
  }

  Future<void> stopAll() async {
    await _dio.post<dynamic>('/api/company/stop-all');
  }

  Future<void> start() async {
    await _dio.post<dynamic>('/api/company/start');
  }

  Future<List<CompanySuggestion>> suggestions() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/company/suggestions');
    return asMapList(_unwrap(response.data))
        .map(CompanySuggestion.parse)
        .where((CompanySuggestion s) => s.id.isNotEmpty)
        .toList();
  }

  /// قبول اقتراح المدرب. قد يرجع فلوًا محدثًا من السيرفر فنطبقه كما هو.
  Future<CompanyFlowDefinition?> acceptSuggestion(String id) async {
    final Response<dynamic> response =
        await _dio.post<dynamic>('/api/company/suggestions/$id/accept');
    final dynamic data = _unwrap(response.data);
    if (data is Map) {
      return CompanyFlowDefinition.tryParse(
        asMap(data)['flow'] ?? asMap(data)['definition'] ?? data,
      );
    }
    return null;
  }

  Future<void> dismissSuggestion(String id) async {
    await _dio.post<dynamic>('/api/company/suggestions/$id/dismiss');
  }

  // ── القنوات ────────────────────────────────────────────────────────────
  Future<CustomerCardLink> createCustomerCardLink(String contactId) async {
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/api/customer-card/links',
      data: <String, dynamic>{'contactId': contactId},
    );
    return CustomerCardLink.parse(_unwrap(response.data));
  }

  Future<TelegramStatus> telegramStatus() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/telegram/status');
    return TelegramStatus.parse(_unwrap(response.data));
  }

  Future<TelegramLinkCode> telegramLinkCode({String? contactId}) async {
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/api/telegram/link-code',
      data: <String, dynamic>{
        if (contactId != null && contactId.isNotEmpty) 'contactId': contactId,
      },
    );
    return TelegramLinkCode.parse(_unwrap(response.data));
  }

  // ── صندوق التحويلات اليدوي ─────────────────────────────────────────────
  /// إدخال يدوي فقط: ميزان لا يقرأ InstaPay/Vodafone Cash تلقائيًا.
  /// التحويلة تظهر كموافقة لصاحب المحل ولا تسجل فلوس وحدها.
  Future<void> submitTransfer({
    required double amount,
    required String senderName,
    required String channel,
    String reference = '',
  }) async {
    await _dio.post<dynamic>(
      '/api/company/transfers',
      data: <String, dynamic>{
        'amount': amount,
        'senderName': senderName,
        'channel': channel,
        'reference': reference,
      },
    );
  }

  Future<CompanyFlowDefinition?> loadLocal() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_localKey);
    if (raw == null) return null;
    return CompanyFlowDefinition.tryParse(raw);
  }

  Future<void> saveLocalOnly(CompanyFlowDefinition flow) => _saveLocal(flow);

  /// الباك إند بيرد بصيغة { success, message, data }.
  dynamic _unwrap(dynamic data) {
    if (data is Map && data.containsKey('data')) return data['data'];
    return data;
  }

  Future<void> _saveLocal(CompanyFlowDefinition flow) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localKey, flow.encode());
  }
}
