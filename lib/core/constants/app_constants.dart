// lib/core/constants/app_constants.dart
abstract class AppConstants {
  static const String appName = 'Flutter Boilerplate';
  static const String baseUrl = 'https://api.example.com';
  static const int pageSize = 20;
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration apiTimeout = Duration(seconds: 15);
  static const int maxRetries = 2;
}

abstract class SecureStorageKeys {
  static const String token = 'access_token';
  static const String refreshToken = 'refresh_token';
  static const String userId = 'user_id';
}

abstract class SharedPrefKeys {
  static const String isDarkMode = 'is_dark_mode';
  static const String isOnboardingDone = 'is_onboarding_done';
  static const String language = 'language';
}
