// lib/core/router/route_names.dart
abstract class RouteName {
  static const String splash = 'splash';
  static const String onboarding = 'onboarding';
  static const String login = 'login';
  static const String register = 'register';
  static const String home = 'home';
  static const String profile = 'profile';
  static const String profileEdit = 'profileEdit';
  static const String settings = 'settings';
  static const String settingsTheme = 'settingsTheme';
  static const String notFound = 'notFound';
}

abstract class RoutePath {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String profileEdit = 'edit';
  static const String settings = '/settings';
  static const String settingsTheme = 'theme';
  static const String notFound = '/not-found';
}
