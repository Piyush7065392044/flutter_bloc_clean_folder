// lib/core/error/exceptions.dart

/// Exception thrown when a server-related error occurs
class ServerException implements Exception {
  final String message;
  ServerException([this.message = "Server error occurred"]);

  @override
  String toString() => "ServerException: $message";
}

/// Exception thrown when a cache-related error occurs
class CacheException implements Exception {
  final String message;
  CacheException([this.message = "Cache error occurred"]);

  @override
  String toString() => "CacheException: $message";
}
