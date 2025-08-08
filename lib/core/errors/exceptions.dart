/// Base exception class for all application exceptions.
class AppException implements Exception {
  final String message;
  final String? code;

  AppException(this.message, {this.code});

  @override
  String toString() => code != null ? '$code: $message' : message;
}

/// Exception thrown when there is a network connectivity issue.
class NetworkException extends AppException {
  NetworkException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when a request times out.
class TimeoutException extends AppException {
  TimeoutException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when the server returns a 400 Bad Request response.
class BadRequestException extends AppException {
  BadRequestException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when the server returns a 401 Unauthorized or 403 Forbidden response.
class UnauthorizedException extends AppException {
  UnauthorizedException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when the server returns a 404 Not Found response.
class NotFoundException extends AppException {
  NotFoundException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when the server returns a 500 Internal Server Error or other server error.
class ServerException extends AppException {
  ServerException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when a request is cancelled.
class RequestCancelledException extends AppException {
  RequestCancelledException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when an unknown error occurs.
class UnknownException extends AppException {
  UnknownException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when there is a cache-related error.
class CacheException extends AppException {
  CacheException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when there is a validation error.
class ValidationException extends AppException {
  final Map<String, List<String>>? errors;

  ValidationException(String message, {this.errors, String? code}) : super(message, code: code);
}

/// Exception thrown when there is an authentication error.
class AuthenticationException extends AppException {
  AuthenticationException(String message, {String? code}) : super(message, code: code);
}

/// Exception thrown when there is a permission error.
class PermissionException extends AppException {
  PermissionException(String message, {String? code}) : super(message, code: code);
}