// lib/core/network/dio_client.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../constants/app_constants.dart';
import '../errors/error_handler.dart';
import '../errors/failures.dart';
import '../utils/app_logger.dart';
import 'interceptors/auth_interceptor.dart';
import 'interceptors/retry_interceptor.dart';

enum HttpMethod { get, post, put, patch, delete }

class DioClient {
  late final Dio _dio;

  DioClient() {
    final options = BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: AppConstants.apiTimeout,
      receiveTimeout: AppConstants.apiTimeout,
      sendTimeout: AppConstants.apiTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    _dio = Dio(options);

    _dio.interceptors.addAll([
      AuthInterceptor(),
      RetryInterceptor(_dio),
    ]);

    if (kDebugMode) {
      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }
  }

  /// Single dynamic request method supporting all HTTP methods via the [HttpMethod] enum.
  Future<Either<Failure, T>> request<T>(
    String path, {
    required HttpMethod method,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
    void Function(int sent, int total)? onProgress,
  }) async {
    try {
      final response = await _dio.request(
        path,
        data: data,
        queryParameters: queryParameters,
        options: Options(method: method.name.toUpperCase()),
        cancelToken: cancelToken,
        onSendProgress: method == HttpMethod.post || method == HttpMethod.put || method == HttpMethod.patch ? onProgress : null,
        onReceiveProgress: method == HttpMethod.get ? onProgress : null,
      );
      final responseData = response.data;
      if (fromJson != null) {
        return Either.right(fromJson(responseData));
      }
      return Either.right(responseData as T);
    } on DioException catch (e) {
      return Either.left(ErrorHandler.fromDioFailure(e));
    } catch (e, stack) {
      AppLogger.error('${method.name.toUpperCase()} request error: $path', e, stack);
      return Either.left(UnknownFailure(
        message: e.toString(),
        originalException: e,
      ));
    }
  }

  // Convenience wrapper methods

  Future<Either<Failure, T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) async {
    return request<T>(
      path,
      method: HttpMethod.get,
      queryParameters: queryParameters,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Either<Failure, T>> post<T>(
    String path, {
    dynamic data,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) async {
    return request<T>(
      path,
      method: HttpMethod.post,
      data: data,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Either<Failure, T>> put<T>(
    String path, {
    dynamic data,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) async {
    return request<T>(
      path,
      method: HttpMethod.put,
      data: data,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Either<Failure, T>> patch<T>(
    String path, {
    dynamic data,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) async {
    return request<T>(
      path,
      method: HttpMethod.patch,
      data: data,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Either<Failure, T>> delete<T>(
    String path, {
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) async {
    return request<T>(
      path,
      method: HttpMethod.delete,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }

  Future<Either<Failure, T>> upload<T>(
    String path,
    FormData formData, {
    void Function(int sent, int total)? onProgress,
    T Function(dynamic json)? fromJson,
    CancelToken? cancelToken,
  }) async {
    return request<T>(
      path,
      method: HttpMethod.post,
      data: formData,
      onProgress: onProgress,
      fromJson: fromJson,
      cancelToken: cancelToken,
    );
  }
}
