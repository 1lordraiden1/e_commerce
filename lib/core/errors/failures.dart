import 'package:equatable/equatable.dart';
import 'package:e_commerce/core/constants/app_constants.dart';

/// Base failure class for all domain-level failures.
/// 
/// This class extends [Equatable] to allow for easy comparison of failure objects.
abstract class Failure extends Equatable {
  final String message;
  final String? code;

  const Failure(this.message, {this.code});

  @override
  List<Object?> get props => [message, code];
}

/// Represents a failure due to network connectivity issues.
class NetworkFailure extends Failure {
  const NetworkFailure([String message = AppConstants.networkErrorMessage]) : super(message);
}

/// Represents a failure due to server errors.
class ServerFailure extends Failure {
  const ServerFailure([String message = AppConstants.serverErrorMessage, String? code]) : super(message, code: code);
}

/// Represents a failure due to cache-related errors.
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Cache operation failed', String? code]) : super(message, code: code);
}

/// Represents a failure due to authentication issues.
class AuthFailure extends Failure {
  const AuthFailure([String message = AppConstants.authErrorMessage, String? code]) : super(message, code: code);
}

/// Represents a failure due to validation errors.
class ValidationFailure extends Failure {
  final Map<String, List<String>>? errors;

  const ValidationFailure([String message = AppConstants.validationErrorMessage, this.errors, String? code]) : super(message, code: code);

  @override
  List<Object?> get props => [message, code, errors];
}

/// Represents a failure due to not finding a requested resource.
class NotFoundFailure extends Failure {
  const NotFoundFailure([String message = 'Resource not found', String? code]) : super(message, code: code);
}

/// Represents a failure due to permission issues.
class PermissionFailure extends Failure {
  const PermissionFailure([String message = 'Permission denied', String? code]) : super(message, code: code);
}

/// Represents a failure due to timeout issues.
class TimeoutFailure extends Failure {
  const TimeoutFailure([String message = AppConstants.timeoutErrorMessage, String? code]) : super(message, code: code);
}

/// Represents a failure due to unknown errors.
class UnknownFailure extends Failure {
  const UnknownFailure([String message = AppConstants.unknownErrorMessage, String? code]) : super(message, code: code);
}