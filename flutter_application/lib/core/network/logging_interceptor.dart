import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:flutter_application/core/storage/secure_storage.dart';

<<<<<<< HEAD:flutter_application/lib/core/network/api_interceptor.dart
class ApiInterceptor extends Interceptor {
  final SecureStorage secureStorage;

  ApiInterceptor({required this.secureStorage});

=======
class LoggingInterceptor extends Interceptor {
>>>>>>> 65abf4590d98b7a4d87f2d8e3cc4da2aa1ef60da:flutter_application/lib/core/network/logging_interceptor.dart
  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final data = await secureStorage.getData();
    final token = data['token'];

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    log('REQUEST[${options.method}] => PATH: ${options.path}');
    log('HEADERS: ${options.headers}');

    handler.next(options);
  }
}
