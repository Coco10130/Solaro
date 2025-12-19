import 'package:dio/dio.dart';
import 'package:flutter_application/core/network/api_headers.dart';

class AuthInterceptor extends Interceptor {
  final ApiHeaders apiHeaders;

  AuthInterceptor({required this.apiHeaders});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (options.extra['auth'] == true) {
      options.headers.addAll(await apiHeaders.getApiHeaders());
    }
    super.onRequest(options, handler);
  }
}
