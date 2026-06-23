// lib/core/network/interceptors/retry_interceptor.dart
import 'package:dio/dio.dart';

import '../../constants/app_constants.dart';
import '../../errors/error_handler.dart';
import '../../errors/exceptions.dart';

class RetryInterceptor extends Interceptor {
  final Dio dio;

  RetryInterceptor(this.dio);

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    final extra = Map<String, dynamic>.from(err.requestOptions.extra);
    final int retryCount = (extra['retryCount'] as int?) ?? 0;

    final appEx = ErrorHandler.fromDioException(err);
    final isRetryable = appEx is NetworkException || appEx is TimeoutException;

    if (isRetryable && retryCount < AppConstants.maxRetries) {
      final nextRetryCount = retryCount + 1;
      extra['retryCount'] = nextRetryCount;

      final delaySeconds = nextRetryCount; // 1s, then 2s
      await Future.delayed(Duration(seconds: delaySeconds));

      try {
        final response = await dio.request(
          err.requestOptions.path,
          data: err.requestOptions.data,
          queryParameters: err.requestOptions.queryParameters,
          cancelToken: err.requestOptions.cancelToken,
          options: Options(
            method: err.requestOptions.method,
            headers: err.requestOptions.headers,
            extra: extra,
          ),
          onSendProgress: err.requestOptions.onSendProgress,
          onReceiveProgress: err.requestOptions.onReceiveProgress,
        );
        return handler.resolve(response);
      } on DioException catch (retryErr) {
        return handler.next(retryErr);
      }
    }
    return handler.next(err);
  }
}
