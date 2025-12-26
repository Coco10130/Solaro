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
      final headers = await apiHeaders.getApiHeaders();
      if (headers == null) {
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.cancel,
            error: 'No authentication token found',
          ),
        );
      }

      options.headers.addAll(headers);
    }
    super.onRequest(options, handler);
  }
}
