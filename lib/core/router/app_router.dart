// lib/core/router/app_router.dart
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_constants.dart';
import 'route_names.dart';
import '../../features/home/presentation/screens/home_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: navigatorKey,
  initialLocation: RoutePath.splash,
  redirect: (context, state) async {
    final isSplash = state.uri.path == RoutePath.splash;
    if (isSplash) return null;

    const secureStorage = FlutterSecureStorage();
    final token = await secureStorage.read(key: SecureStorageKeys.token);
    final isAuthenticated = token != null;

    final isLoggingIn = state.uri.path == RoutePath.login || state.uri.path == RoutePath.register;
    final isOnboarding = state.uri.path == RoutePath.onboarding;

    if (!isAuthenticated && !isLoggingIn && !isOnboarding) {
      return RoutePath.login;
    }

    if (isAuthenticated && isLoggingIn) {
      return RoutePath.home;
    }

    return null;
  },
  errorBuilder: (context, state) => RouteErrorScreen(error: state.error),
  routes: [
    GoRoute(
      path: RoutePath.splash,
      name: RouteName.splash,
      pageBuilder: (context, state) => _fadeTransitionPage(context, state, const SplashScreen()),
    ),
    GoRoute(
      path: RoutePath.onboarding,
      name: RouteName.onboarding,
      pageBuilder: (context, state) => _fadeTransitionPage(context, state, const OnboardingScreen()),
    ),
    GoRoute(
      path: RoutePath.login,
      name: RouteName.login,
      pageBuilder: (context, state) => _fadeTransitionPage(context, state, const LoginScreen()),
    ),
    GoRoute(
      path: RoutePath.register,
      name: RouteName.register,
      pageBuilder: (context, state) => _fadeTransitionPage(context, state, const RegisterScreen()),
    ),
    GoRoute(
      path: RoutePath.notFound,
      name: RouteName.notFound,
      pageBuilder: (context, state) => _fadeTransitionPage(context, state, const NotFoundScreen()),
    ),
    ShellRoute(
      builder: (context, state, child) => MainScaffold(child: child),
      routes: [
        GoRoute(
          path: RoutePath.home,
          name: RouteName.home,
          pageBuilder: (context, state) => _fadeTransitionPage(context, state, const HomeScreen()),
        ),
        GoRoute(
          path: RoutePath.profile,
          name: RouteName.profile,
          pageBuilder: (context, state) => _fadeTransitionPage(context, state, const ProfileScreen()),
          routes: [
            GoRoute(
              path: RoutePath.profileEdit,
              name: RouteName.profileEdit,
              pageBuilder: (context, state) => _fadeTransitionPage(context, state, const ProfileEditScreen()),
            ),
          ],
        ),
        GoRoute(
          path: RoutePath.settings,
          name: RouteName.settings,
          pageBuilder: (context, state) => _fadeTransitionPage(context, state, const SettingsScreen()),
          routes: [
            GoRoute(
              path: RoutePath.settingsTheme,
              name: RouteName.settingsTheme,
              pageBuilder: (context, state) => _fadeTransitionPage(context, state, const SettingsThemeScreen()),
            ),
          ],
        ),
      ],
    ),
  ],
);

Page<dynamic> _fadeTransitionPage(BuildContext context, GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  );
}

class MainScaffold extends StatelessWidget {
  final Widget child;

  const MainScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    int index = 0;
    if (path.startsWith(RoutePath.profile)) {
      index = 1;
    } else if (path.startsWith(RoutePath.settings)) {
      index = 2;
    }

    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (newIndex) {
          switch (newIndex) {
            case 0:
              context.go(RoutePath.home);
              break;
            case 1:
              context.go(RoutePath.profile);
              break;
            case 2:
              context.go(RoutePath.settings);
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    // Perform async initialization here
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;

    const secureStorage = FlutterSecureStorage();
    final token = await secureStorage.read(key: SecureStorageKeys.token);
    if (!mounted) return;
    
    if (token != null) {
      context.go(RoutePath.home);
    } else {
      context.go(RoutePath.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Onboarding')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go(RoutePath.login),
          child: const Text('Get Started'),
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () async {
                const secureStorage = FlutterSecureStorage();
                await secureStorage.write(key: SecureStorageKeys.token, value: 'dummy_token');
                if (context.mounted) {
                  context.go(RoutePath.home);
                }
              },
              child: const Text('Log In (Sets Dummy Token)'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.go(RoutePath.register),
              child: const Text('Create Account'),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go(RoutePath.login),
          child: const Text('Go to Login'),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Profile Screen'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.go('${RoutePath.profile}/${RoutePath.profileEdit}'),
              child: const Text('Edit Profile'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                const secureStorage = FlutterSecureStorage();
                await secureStorage.delete(key: SecureStorageKeys.token);
                if (context.mounted) {
                  context.go(RoutePath.login);
                }
              },
              child: const Text('Log Out'),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profile')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.pop(),
          child: const Text('Save Changes'),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go('${RoutePath.settings}/${RoutePath.settingsTheme}'),
          child: const Text('Theme Settings'),
        ),
      ),
    );
  }
}

class SettingsThemeScreen extends StatelessWidget {
  const SettingsThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme Settings')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.pop(),
          child: const Text('Back to Settings'),
        ),
      ),
    );
  }
}

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Not Found')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.go(RoutePath.home),
          child: const Text('Go Home'),
        ),
      ),
    );
  }
}

class RouteErrorScreen extends StatelessWidget {
  final Exception? error;

  const RouteErrorScreen({super.key, this.error});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Routing Error')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text(
                'Something went wrong!',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                error?.toString() ?? 'Unknown routing error',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => context.go(RoutePath.home),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
