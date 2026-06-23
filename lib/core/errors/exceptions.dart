// lib/core/errors/exceptions.dart
abstract class AppException implements Exception {
  final String message;
  final String? code;
  final StackTrace? stackTrace;

  const AppException({
    required this.message,
    this.code,
    this.stackTrace,
  });

  String get userMessage;

  @override
  String toString() {
    return 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
  }
}

class NetworkException extends AppException {
  const NetworkException({
    super.message = 'No internet connection',
    super.code = 'NETWORK_ERROR',
    super.stackTrace,
  });

  @override
  String get userMessage => 'No internet connection. Please check your network and try again.';

  @override
  String toString() => 'NetworkException: $message';
}

class TimeoutException extends AppException {
  const TimeoutException({
    super.message = 'Connection timed out',
    super.code = 'TIMEOUT_ERROR',
    super.stackTrace,
  });

  @override
  String get userMessage => 'Connection timed out. Please check your connection stability and try again.';

  @override
  String toString() => 'TimeoutException: $message';
}

class ServerException extends AppException {
  final int statusCode;

  const ServerException({
    required this.statusCode,
    super.message = 'Internal server error',
    super.code = 'SERVER_ERROR',
    super.stackTrace,
  });

  @override
  String get userMessage => 'A server error occurred (Status: $statusCode). Please try again later.';

  @override
  String toString() => 'ServerException ($statusCode): $message';
}

class UnauthorizedException extends AppException {
  const UnauthorizedException({
    super.message = 'Unauthorized access',
    super.code = 'UNAUTHORIZED',
    super.stackTrace,
  });

  @override
  String get userMessage => 'Your session has expired. Please log in again.';

  @override
  String toString() => 'UnauthorizedException: $message';
}

class ForbiddenException extends AppException {
  const ForbiddenException({
    super.message = 'Access forbidden',
    super.code = 'FORBIDDEN',
    super.stackTrace,
  });

  @override
  String get userMessage => 'You do not have permission to perform this action.';

  @override
  String toString() => 'ForbiddenException: $message';
}

class NotFoundException extends AppException {
  const NotFoundException({
    super.message = 'Resource not found',
    super.code = 'NOT_FOUND',
    super.stackTrace,
  });

  @override
  String get userMessage => 'The requested resource was not found.';

  @override
  String toString() => 'NotFoundException: $message';
}

class ValidationException extends AppException {
  final Map<String, List<String>>? fieldErrors;

  const ValidationException({
    this.fieldErrors,
    super.message = 'Validation failed',
    super.code = 'VALIDATION_ERROR',
    super.stackTrace,
  });

  @override
  String get userMessage {
    if (fieldErrors == null || fieldErrors!.isEmpty) {
      return 'Please check the information entered and try again.';
    }
    return fieldErrors!.values.map((errors) => errors.join(', ')).join('\n');
  }

  @override
  String toString() => 'ValidationException: $message (Errors: $fieldErrors)';
}

class ConflictException extends AppException {
  const ConflictException({
    super.message = 'Resource conflict',
    super.code = 'CONFLICT',
    super.stackTrace,
  });

  @override
  String get userMessage => 'A conflict occurred. The resource might already exist.';

  @override
  String toString() => 'ConflictException: $message';
}

class TooManyRequestsException extends AppException {
  final int? retryAfterSeconds;

  const TooManyRequestsException({
    this.retryAfterSeconds,
    super.message = 'Too many requests',
    super.code = 'TOO_MANY_REQUESTS',
    super.stackTrace,
  });

  @override
  String get userMessage {
    if (retryAfterSeconds != null) {
      return 'Too many requests. Please try again after $retryAfterSeconds seconds.';
    }
    return 'Too many requests. Please try again in a bit.';
  }

  @override
  String toString() => 'TooManyRequestsException: $message (Retry after: $retryAfterSeconds)';
}

class CacheException extends AppException {
  const CacheException({
    required super.message,
    super.code = 'CACHE_ERROR',
    super.stackTrace,
  });

  @override
  String get userMessage => 'Failed to access local storage. Details: $message';

  @override
  String toString() => 'CacheException: $message';
}

class ParseException extends AppException {
  const ParseException({
    required super.message,
    super.code = 'PARSE_ERROR',
    super.stackTrace,
  });

  @override
  String get userMessage => 'An error occurred while parsing server data.';

  @override
  String toString() => 'ParseException: $message';
}

class UnknownException extends AppException {
  const UnknownException({
    super.message = 'An unknown error occurred',
    super.code = 'UNKNOWN',
    super.stackTrace,
  });

  @override
  String get userMessage => 'An unexpected error occurred. Please try again.';

  @override
  String toString() => 'UnknownException: $message';
}
