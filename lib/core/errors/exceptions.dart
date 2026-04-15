class AppException implements Exception {
  final String message;
  final int? code;

  AppException(this.message, {this.code});

  @override
  String toString() => message;
}

// Network / API
class ServerException extends AppException {
  ServerException([super.message = "Server error", int? code])
      : super(code: code);
}

class UnauthorizedException extends AppException {
  UnauthorizedException([super.message = "Unauthorized"])
      : super(code: 401);
}

class NotFoundException extends AppException {
  NotFoundException([super.message = "Not found"])
      : super(code: 404);
}

// Local
class CacheException extends AppException {
  CacheException([super.message = "Cache error"]);
}

// Connectivity
class NetworkException extends AppException {
  NetworkException([super.message = "No internet connection"]);
}

// Unknown
class UnknownException extends AppException {
  UnknownException([super.message = "Unknown error"]);
}