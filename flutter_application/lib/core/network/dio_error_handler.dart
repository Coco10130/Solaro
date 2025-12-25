import 'package:dio/dio.dart';
import '../error/exceptions.dart';

class DioErrorHandler {
  static Exception handle(DioException error) {
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout) {
      return NetworkException('Connection timeout. Please try again.');
    }

    if (error.type == DioExceptionType.badResponse) {
      final statusCode = error.response?.statusCode;
      final message =
          error.response?.data['errorMessage'] ?? 'Server error occurred';

      if (statusCode == 401 || statusCode == 403) {
        return UnauthorizedException(message);
      }

      return ServerException(message);
    }

    if (error.type == DioExceptionType.connectionError) {
      return NetworkException('No internet connection');
    }

    return ServerException('Unexpected server error');
  }
}