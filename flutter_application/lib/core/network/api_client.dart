import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_constants.dart';
<<<<<<< HEAD
import 'package:flutter_application/core/network/api_interceptor.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';
=======
import 'package:flutter_application/core/network/auth_interceptor.dart';
import 'package:flutter_application/core/network/logging_interceptor.dart';
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
import 'package:flutter_application/core/utils/dio_error_handler.dart';

class ApiClient {
  final Dio _dio;
  final SecureStorage secureStorage;

<<<<<<< HEAD
  ApiClient(this._dio, this.secureStorage) {
=======
  ApiClient(this._dio, AuthInterceptor authInterceptor) {
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    );

<<<<<<< HEAD
    _dio.interceptors.add(ApiInterceptor(secureStorage: secureStorage));

=======
    _dio.interceptors.add(authInterceptor);
    _dio.interceptors.add(LoggingInterceptor());
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da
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
