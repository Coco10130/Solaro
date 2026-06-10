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
      final data = error.response?.data;
      String message;
      if (data is Map<String, dynamic>) {
        message =
            data['errorMessage'] ??
            data['serverError'] ??
            'Server error occurred';
      } else {
        message = 'Resource not found';
      }

      if (statusCode == 401 || statusCode == 403) {
        return UnauthorizedException(message);
      }

      if (statusCode == 404) {
        return NotFoundException(message);
      }

      return ServerException(message);
    }

    if (error.type == DioExceptionType.connectionError) {
      return NetworkException('No internet connection');
    }

    return ServerException('Unexpected server error');
  }
}
