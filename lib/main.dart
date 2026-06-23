// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/network/dio_client.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/home/data/repositories/home_repository_impl.dart';
import 'features/home/domain/repositories/home_repository.dart';
import 'features/home/domain/usecases/get_home_data_usecase.dart';
import 'features/home/presentation/controllers/home_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _initDependencies();
  runApp(const MyApp());
}

void _initDependencies() {
  final dioClient = Get.put(DioClient(), permanent: true);

  final homeRepository = Get.put<HomeRepository>(HomeRepositoryImpl(dioClient), permanent: true);
  final getHomeDataUseCase = Get.put(GetHomeDataUseCase(homeRepository), permanent: true);
  Get.put(HomeController(getHomeDataUseCase), permanent: true);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Boilerplate',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
    );
  }
}
