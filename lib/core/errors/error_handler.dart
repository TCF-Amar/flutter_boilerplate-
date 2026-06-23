// lib/core/errors/error_handler.dart
import 'package:dio/dio.dart';
import 'exceptions.dart';
import 'failures.dart';
import '../utils/app_logger.dart';

abstract class ErrorHandler {
  static AppException fromDioException(DioException e) {
    AppLogger.error(
      'DioException: [${e.type}] - ${e.message} (Status: ${e.response?.statusCode})',
      e,
      e.stackTrace,
    );
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException(
          message: e.message ?? 'Connection timed out',
          stackTrace: e.stackTrace,
        );

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 500;
        final data = e.response?.data;

        if (statusCode == 400) {
          final fieldErrors = _parseFieldErrors(data);
          return ValidationException(
            fieldErrors: fieldErrors,
            message: e.message ?? 'Bad request',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode == 401) {
          return UnauthorizedException(
            message: e.message ?? 'Unauthorized access',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode == 403) {
          return ForbiddenException(
            message: e.message ?? 'Access forbidden',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode == 404) {
          return NotFoundException(
            message: e.message ?? 'Resource not found',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode == 409) {
          return ConflictException(
            message: e.message ?? 'Conflict occurred',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode == 422) {
          final fieldErrors = _parseFieldErrors(data);
          return ValidationException(
            fieldErrors: fieldErrors,
            message: e.message ?? 'Validation failed',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode == 429) {
          final retryAfter = _parseRetryAfter(e);
          return TooManyRequestsException(
            retryAfterSeconds: retryAfter,
            message: e.message ?? 'Too many requests',
            stackTrace: e.stackTrace,
          );
        } else if (statusCode >= 500) {
          return ServerException(
            statusCode: statusCode,
            message: e.message ?? 'Server error',
            stackTrace: e.stackTrace,
          );
        }
        return UnknownException(
          message: e.message ?? 'Unexpected status code: $statusCode',
          stackTrace: e.stackTrace,
        );

      case DioExceptionType.cancel:
        return UnknownException(
          message: 'Request was cancelled',
          stackTrace: e.stackTrace,
        );

      case DioExceptionType.connectionError:
        return NetworkException(
          message: e.message ?? 'Connection error',
          stackTrace: e.stackTrace,
        );

      case DioExceptionType.badCertificate:
        return UnknownException(
          message: 'Bad SSL certificate',
          stackTrace: e.stackTrace,
        );

      case DioExceptionType.unknown:
        // Handle SocketException check inside unknown type
        final errorMessage = e.message ?? '';
        if (errorMessage.contains('SocketException') || errorMessage.contains('HandshakeException')) {
          return NetworkException(
            message: errorMessage,
            stackTrace: e.stackTrace,
          );
        }
        return UnknownException(
          message: errorMessage.isNotEmpty ? errorMessage : 'An unknown network error occurred',
          stackTrace: e.stackTrace,
        );
    }
  }

  static Failure toFailure(AppException e) {
    if (e is NetworkException) {
      return NetworkFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is TimeoutException) {
      return NetworkFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is ServerException) {
      return ServerFailure(
        statusCode: e.statusCode,
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is UnauthorizedException) {
      return AuthFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is ForbiddenException) {
      return ForbiddenFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is NotFoundException) {
      return NotFoundFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is ValidationException) {
      return ValidationFailure(
        fieldErrors: e.fieldErrors,
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is ConflictException) {
      return ValidationFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is TooManyRequestsException) {
      return ServerFailure(
        statusCode: 429,
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is CacheException) {
      return CacheFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else if (e is ParseException) {
      return ParseFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    } else {
      return UnknownFailure(
        message: e.message,
        code: e.code,
        originalException: e,
      );
    }
  }

  static Failure fromDioFailure(DioException e) {
    return toFailure(fromDioException(e));
  }

  static Map<String, List<String>>? _parseFieldErrors(dynamic data) {
    if (data is! Map) return null;

    final errorsData = data['errors'] ?? data['message'];

    if (errorsData is Map) {
      final Map<String, List<String>> result = {};
      errorsData.forEach((key, value) {
        if (value is List) {
          result[key] = value.map((e) => e.toString()).toList();
        } else if (value is String) {
          result[key] = [value];
        } else {
          result[key] = [value.toString()];
        }
      });
      return result;
    }

    if (errorsData is String) {
      return {
        'general': [errorsData]
      };
    }

    // Try mapping top level data if it fits error shape
    final Map<String, List<String>> result = {};
    data.forEach((key, value) {
      if (value is List) {
        result[key.toString()] = value.map((e) => e.toString()).toList();
      } else if (value is String) {
        result[key.toString()] = [value];
      }
    });

    return result.isNotEmpty ? result : null;
  }

  static int? _parseRetryAfter(DioException e) {
    final retryAfterHeader = e.response?.headers.value('retry-after');
    if (retryAfterHeader != null) {
      return int.tryParse(retryAfterHeader);
    }
    return null;
  }
}
