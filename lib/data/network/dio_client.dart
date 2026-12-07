// ignore_for_file: constant_identifier_names

import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:mizan/app/utils/constants.dart';
import 'package:mizan/app/services/session_manager.dart';
import 'package:mizan/data/local/token_local_data_source.dart';
import 'package:mizan/data/network/auth_interceptor.dart';
import 'package:mizan/data/network/retry_interceptor.dart';
import 'package:mizan/data/network/timing_interceptor.dart';

const String APPLICATION_JSON = "application/json";
const String CONTENT_TYPE = "content-type";
const String ACCEPT = "accept";

@lazySingleton
class DioFactory {
  late final Dio dio;

  DioFactory(
    TokenLocalDataSource tokenLocalDataSource,
    SessionManager sessionManager,
  ) {
    final Map<String, String> headers = <String, String>{
      CONTENT_TYPE: APPLICATION_JSON,
      ACCEPT: APPLICATION_JSON,
    };

    // authDio منفصل (بدون AuthInterceptor) لتجنب الـ loop عند refresh
    final Dio authDio = Dio(
      BaseOptions(
        baseUrl: Constants.baseUrl,
        headers: headers,
        connectTimeout: const Duration(milliseconds: Constants.apiTimeOut),
        receiveTimeout: const Duration(milliseconds: Constants.apiTimeOut),
        sendTimeout: const Duration(milliseconds: Constants.apiTimeOut),
      ),
    );

    if (!kReleaseMode) {
      (authDio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final HttpClient client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      };
    }

    dio = Dio(
      BaseOptions(
        baseUrl: Constants.baseUrl,
        headers: headers,
        connectTimeout: const Duration(milliseconds: Constants.apiTimeOut),
        receiveTimeout: const Duration(milliseconds: Constants.apiTimeOut),
        sendTimeout: const Duration(milliseconds: Constants.apiTimeOut),
      ),
    );

    if (!kReleaseMode) {
      // Bypass SSL certificate errors in debug mode (e.g. self-signed / duckdns certs)
      (dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
        final HttpClient client = HttpClient();
        client.badCertificateCallback =
            (X509Certificate cert, String host, int port) => true;
        return client;
      };

      // Log all requests, responses and errors
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest:
              (RequestOptions options, RequestInterceptorHandler handler) {
                debugPrint('┌── REQUEST ──────────────────────────');
                debugPrint('│ URL: ${options.baseUrl}${options.path}');
                debugPrint('│ Method: ${options.method}');
                debugPrint('│ Data: ${options.data}');
                debugPrint('└─────────────────────────────────────');
                handler.next(options);
              },
          onResponse:
              (Response<dynamic> response, ResponseInterceptorHandler handler) {
                debugPrint('┌── RESPONSE ─────────────────────────');
                debugPrint('│ Status: ${response.statusCode}');
                debugPrint('│ Data: ${response.data}');
                debugPrint('└─────────────────────────────────────');
                handler.next(response);
              },
          onError: (DioException error, ErrorInterceptorHandler handler) {
            debugPrint('┌── ERROR ────────────────────────────');
            debugPrint('│ Type: ${error.type}');
            debugPrint('│ Message: ${error.message}');
            debugPrint('│ Status: ${error.response?.statusCode}');
            debugPrint('│ Data: ${error.response?.data}');
            debugPrint('│ Error: ${error.error}');
            debugPrint('└─────────────────────────────────────');
            handler.next(error);
          },
        ),
      );
    }

    if (!kReleaseMode) dio.interceptors.add(TimingInterceptor());
    dio.interceptors.add(RetryInterceptor(dio));

    // AuthInterceptor على الـ dio الرئيسي فقط
    dio.interceptors.add(
      AuthInterceptor(
        tokenLocalDataSource: tokenLocalDataSource,
        authDio: authDio,
        sessionManager: sessionManager,
      ),
    );
  }
}
