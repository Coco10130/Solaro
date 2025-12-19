import 'package:dio/dio.dart';
import 'dart:developer';
import 'package:flutter_application/core/storage/secure_storage.dart';

class ApiInterceptor extends Interceptor {
  final SecureStorage secureStorage;

  ApiInterceptor({required this.secureStorage});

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
