class ServerException implements Exception {
  final String message;
  final int? statusCode;
  ServerException(this.message, {this.statusCode});
}

class GoogleAuthException implements Exception {
  final String message;
  GoogleAuthException(this.message);
}

class CacheException implements Exception {
  final String message;
  CacheException([this.message = 'Cache error']);
}