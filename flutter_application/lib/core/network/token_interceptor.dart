import 'package:dio/dio.dart';
import 'package:flutter_application/core/storage/secure_storage.dart';

class TokenInterceptor extends Interceptor {
  final SecureStorage secureStorage;
  final Function()? onTokenExpired;

  TokenInterceptor({required this.secureStorage, this.onTokenExpired});

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await _handleTokenExpired();

      return handler.reject(
        DioException(
          requestOptions: err.requestOptions,
          type: DioExceptionType.badResponse,
          response: err.response,
          error: 'Session expired. Please login again.',
        ),
      );
    }

    return handler.next(err);
  }

  Future<void> _handleTokenExpired() async {
    // Clear stored token
    await secureStorage.deleteAuthData();

    // Trigger logout callback
    onTokenExpired?.call();
  }
}
