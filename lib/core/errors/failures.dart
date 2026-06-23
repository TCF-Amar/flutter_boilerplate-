// lib/core/errors/failures.dart
sealed class Failure {
  final String message;
  final String? code;
  final Object? originalException;

  const Failure({
    required this.message,
    this.code,
    this.originalException,
  });
}

class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection',
    super.code = 'NETWORK_FAILURE',
    super.originalException,
  });
}

class ServerFailure extends Failure {
  final int statusCode;

  const ServerFailure({
    required this.statusCode,
    super.message = 'Internal server error',
    super.code = 'SERVER_FAILURE',
    super.originalException,
  });
}

class AuthFailure extends Failure {
  const AuthFailure({
    super.message = 'Unauthorized access',
    super.code = 'AUTH_FAILURE',
    super.originalException,
  });
}

class ForbiddenFailure extends Failure {
  const ForbiddenFailure({
    super.message = 'Access forbidden',
    super.code = 'FORBIDDEN_FAILURE',
    super.originalException,
  });
}

class NotFoundFailure extends Failure {
  const NotFoundFailure({
    super.message = 'Resource not found',
    super.code = 'NOT_FOUND_FAILURE',
    super.originalException,
  });
}

class ValidationFailure extends Failure {
  final Map<String, List<String>>? fieldErrors;

  const ValidationFailure({
    this.fieldErrors,
    super.message = 'Validation failed',
    super.code = 'VALIDATION_FAILURE',
    super.originalException,
  });
}

class CacheFailure extends Failure {
  const CacheFailure({
    required super.message,
    super.code = 'CACHE_FAILURE',
    super.originalException,
  });
}

class ParseFailure extends Failure {
  const ParseFailure({
    required super.message,
    super.code = 'PARSE_FAILURE',
    super.originalException,
  });
}

class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred',
    super.code = 'UNKNOWN_FAILURE',
    super.originalException,
  });
}

extension FailureExt on Failure {
  String get userMessage {
    switch (this) {
      case NetworkFailure():
        return 'No internet connection. Please check your network and try again.';
      case ServerFailure(statusCode: final sc):
        return 'A server error occurred (Status: $sc). Please try again later.';
      case AuthFailure():
        return 'Your session has expired. Please log in again.';
      case ForbiddenFailure():
        return 'You do not have permission to perform this action.';
      case NotFoundFailure():
        return 'The requested resource was not found.';
      case ValidationFailure(fieldErrors: final fe):
        if (fe == null || fe.isEmpty) {
          return 'Please check the information entered and try again.';
        }
        return fe.values.map((errors) => errors.join(', ')).join('\n');
      case CacheFailure(message: final msg):
        return 'Failed to access local storage. Details: $msg';
      case ParseFailure():
        return 'An error occurred while parsing server data.';
      case UnknownFailure():
        return 'An unexpected error occurred. Please try again.';
    }
  }

  bool get isAuthError => this is AuthFailure;
  bool get isNetworkError => this is NetworkFailure;
}
