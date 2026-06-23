// lib/core/network/interceptors/auth_interceptor.dart
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../constants/app_constants.dart';
import '../../router/app_router.dart';
import '../../router/route_names.dart';

class AuthInterceptor extends Interceptor {
  final _secureStorage = const FlutterSecureStorage();

  AuthInterceptor();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _secureStorage.read(key: SecureStorageKeys.token);
    if (token != null) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      await _secureStorage.delete(key: SecureStorageKeys.token);
      await _secureStorage.delete(key: SecureStorageKeys.refreshToken);
      await _secureStorage.delete(key: SecureStorageKeys.userId);

      try {
        appRouter.go(RoutePath.login);
      } catch (_) {
        if (navigatorKey.currentState != null) {
          navigatorKey.currentState!.pushNamedAndRemoveUntil(
            RoutePath.login,
            (route) => false,
          );
        }
      }
    }
    handler.next(err);
  }
}
