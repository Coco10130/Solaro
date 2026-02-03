import 'package:dio/dio.dart';

import '../../config/di/dependency_injection.dart';
import '../error/dio_error_handler.dart';
import '../storage/secure_storage.dart';
import 'api_constants.dart';
import 'api_headers.dart';
import 'auth_interceptor.dart';
import 'token_interceptor.dart';

class ApiClient {
  final Dio _dio;
  final Function()? onTokenExpired;

  ApiClient(this._dio, {this.onTokenExpired}) {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

    _dio.interceptors.add(
      AuthInterceptor(
        apiHeaders: ApiHeaders(secureStorage: getIt<SecureStorage>()),
      ),
    );

    _dio.interceptors.add(
      TokenInterceptor(
        secureStorage: getIt<SecureStorage>(),
        onTokenExpired: onTokenExpired,
      ),
    );

    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    bool auth = false,
  }) async {
    try {
      return await _dio.get(
        path,
        queryParameters: queryParameters,
        options: Options(extra: {'auth': auth}),
      );
    } on DioException catch (e) {
      throw DioErrorHandler.handle(e);
    }
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool auth = false,
  }) async {
    try {
      return await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'auth': auth}),
      );
    } on DioException catch (e) {
      throw DioErrorHandler.handle(e);
    }
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool auth = false,
  }) async {
    try {
      return await _dio.put(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'auth': auth}),
      );
    } on DioException catch (e) {
      throw DioErrorHandler.handle(e);
    }
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool auth = false,
  }) async {
    try {
      return await _dio.delete(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'auth': auth}),
      );
    } on DioException catch (e) {
      throw DioErrorHandler.handle(e);
    }
  }
}
