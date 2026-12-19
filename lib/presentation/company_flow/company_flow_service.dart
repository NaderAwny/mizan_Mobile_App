import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'company_flow_models.dart';

/// خدمة فلو الشركة — مرحلة 1.
/// تحفظ على السيرفر عبر /api/company-flow، ومعها نسخة محلية احتياطية
/// حتى لا يضيع شغل صاحب المحل لو الشبكة وقعت. لا إرسال حقيقي هنا أبدًا:
/// التجربة الجافة dry-run فقط.
class CompanyFlowService {
  final Dio _dio;

  CompanyFlowService(this._dio);

  static const String _localKey = 'company_flow_definition_v1';

  /// يرجع الفلو المحفوظ على السيرفر، أو null لو مفيش فلو محفوظ بعد.
  /// يرمي DioException عند فشل الشبكة/السيرفر ليظهر خطأ صادق في الواجهة.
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

  Future<CompanyFlowDefinition?> loadLocal() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_localKey);
    if (raw == null) return null;
    return CompanyFlowDefinition.tryParse(raw);
  }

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
