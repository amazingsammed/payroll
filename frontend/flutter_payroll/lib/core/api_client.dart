import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'session_store.dart';

class ApiClient {
  ApiClient._() {
    _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Accept': 'application/json'},
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = SessionStore.instance.token;
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          final organization = SessionStore.instance.organizationId;
          if (organization != null) {
            options.headers['X-Organization-Id'] = '$organization';
          }
          handler.next(options);
        },
        onError: (error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._();
  late final Dio _dio;

  static String get baseUrl {
    const override = String.fromEnvironment('API_BASE_URL');
    if (override.isNotEmpty) return override;
    if (kIsWeb) return 'http://127.0.0.1:8000/api/v1';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000/api/v1';
    }
    return 'http://127.0.0.1:8000/api/v1';
  }

  Future<dynamic> get(String path, {Map<String, dynamic>? query}) async {
    final response = await _dio.get(path, queryParameters: query);
    return _unwrap(response.data);
  }

  Future<dynamic> post(String path, {Object? data}) async {
    final response = await _dio.post(path, data: data);
    return _unwrap(response.data);
  }

  Future<dynamic> patch(String path, {Object? data}) async {
    final response = await _dio.patch(path, data: data);
    return _unwrap(response.data);
  }

  Future<dynamic> put(String path, {Object? data}) async {
    final response = await _dio.put(path, data: data);
    return _unwrap(response.data);
  }

  Future<dynamic> delete(String path) async {
    final response = await _dio.delete(path);
    return _unwrap(response.data);
  }

  dynamic _unwrap(dynamic body) {
    if (body is Map<String, dynamic>) {
      if (body['success'] == false) {
        throw ApiException(body['message']?.toString() ?? 'The request failed.');
      }
      return body['data'];
    }
    return body;
  }
}

class ApiException implements Exception {
  ApiException(this.message, {this.statusCode});

  final String message;
  final int? statusCode;

  @override
  String toString() => message;
}
