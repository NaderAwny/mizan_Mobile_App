import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// عقود RaaS v2 على Dio مباشرة (نفس Dio المشروع بـ AuthInterceptor):
/// multipart للصورة وبايتات WAV للنطق أنسب هنا من Retrofit المولّد،
/// وبكده مفيش ملفات generated جديدة محتاجة build_runner.
abstract class RaasRemoteDataSource {
  Future<Map<String, dynamic>> getTeamOverview();
  Future<Map<String, dynamic>> scanLedger(File image);
  Future<Uint8List> speak(String text);

  /// POST /api/team/collections/contacts/{contactId}/telegram-link
  /// → data{deepLink, qrPayload, expiresAt, instructions}
  Future<Map<String, dynamic>> createCustomerTelegramLink(String contactId);

  /// GET /api/team/collections/contacts/{contactId}/telegram-link
  /// → data{hasValidPhone, isTelegramLinked, consentActive,
  ///        canSendTelegram, canSendEmail, blockReasons}
  Future<Map<String, dynamic>> getCustomerTelegramStatus(String contactId);

  /// DELETE نفس المسار → نفس شكل حالة GET بعد إلغاء الربط والموافقة.
  Future<Map<String, dynamic>> revokeCustomerTelegramLink(String contactId);
}

class RaasRemoteDataSourceImpl implements RaasRemoteDataSource {
  final Dio _dio;

  RaasRemoteDataSourceImpl(this._dio);

  @override
  Future<Map<String, dynamic>> getTeamOverview() async {
    final Response<dynamic> response =
        await _dio.get<dynamic>('/api/team/overview');
    return _asJsonMap(response.data);
  }

  @override
  Future<Map<String, dynamic>> scanLedger(File image) async {
    final FormData formData = FormData.fromMap(<String, dynamic>{
      'file': await MultipartFile.fromFile(
        image.path,
        filename: image.uri.pathSegments.last,
      ),
    });
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/api/ledger/scan',
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
        // قراءة صورة دفتر ممكن تاخد وقت — مهلة أطول من الافتراضية.
        receiveTimeout: const Duration(seconds: 90),
        sendTimeout: const Duration(seconds: 90),
      ),
    );
    return _asJsonMap(response.data);
  }

  @override
  Future<Uint8List> speak(String text) async {
    final Response<List<int>> response = await _dio.post<List<int>>(
      '/api/assistant/speak',
      data: <String, dynamic>{'text': text},
      options: Options(responseType: ResponseType.bytes),
    );
    return Uint8List.fromList(response.data ?? const <int>[]);
  }

  @override
  Future<Map<String, dynamic>> createCustomerTelegramLink(
    String contactId,
  ) async {
    final Response<dynamic> response = await _dio.post<dynamic>(
      '/api/team/collections/contacts/$contactId/telegram-link',
    );
    return _asJsonMap(response.data);
  }

  @override
  Future<Map<String, dynamic>> getCustomerTelegramStatus(
    String contactId,
  ) async {
    final Response<dynamic> response = await _dio.get<dynamic>(
      '/api/team/collections/contacts/$contactId/telegram-link',
    );
    return _asJsonMap(response.data);
  }

  @override
  Future<Map<String, dynamic>> revokeCustomerTelegramLink(
    String contactId,
  ) async {
    final Response<dynamic> response = await _dio.delete<dynamic>(
      '/api/team/collections/contacts/$contactId/telegram-link',
    );
    return _asJsonMap(response.data);
  }

  Map<String, dynamic> _asJsonMap(Object? data) {
    if (data is Map) {
      return data.map((Object? k, Object? v) =>
          MapEntry<String, dynamic>(k.toString(), v));
    }
    return const <String, dynamic>{};
  }
}
