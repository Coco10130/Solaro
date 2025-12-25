import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_constants.dart';
import 'package:flutter_application/core/network/logging_interceptor.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
import 'package:flutter_application/core/utils/dio_error_handler_utils.dart';

class ApiClient {
  final Dio _dio;
  final SecureStorage secureStorage;

  ApiClient(this._dio, this.secureStorage) {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

    // _dio.interceptors.add(ApiInterceptor(secureStorage: secureStorage));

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
