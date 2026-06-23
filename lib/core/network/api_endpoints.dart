// lib/core/network/api_endpoints.dart
abstract class ApiEndpoints {
  static const Auth = _Auth();
  static const Home = _Home();
}

class _Auth {
  const _Auth();
  final login = '/auth/login';
  final register = '/auth/register';
  final logout = '/auth/logout';
  final refreshToken = '/auth/refresh';
}

class _Home {
  const _Home();
  final list = '/home';
  String detail(String id) => '/home/$id';
}
