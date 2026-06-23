// lib/features/home/presentation/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_boilerplate/core/errors/failures.dart';
import 'package:get/get.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/app_text.dart';
import '../controllers/home_controller.dart';
import '../widgets/home_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController _controller = Get.find<HomeController>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _controller.loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Data'),
      ),
      body: Obx(() {
        if (_controller.isLoading.value) {
          return const AppLoader.fullScreen();
        }

        if (_controller.error.value != null) {
          final failure = _controller.error.value!;
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                AppText(failure.userMessage),
                const SizedBox(height: 16),
                AppButton(
                  label: 'Retry',
                  onPressed: () {
                    _controller.fetchHomeData();
                  },
                ),
              ],
            ),
          );
        }

        final list = _controller.homeList;
        if (list.isEmpty) {
          return const Center(
            child: AppText('No home items found.'),
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            await _controller.refreshData();
          },
          child: ListView.builder(
            controller: _scrollController,
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: HomeCardWidget(entity: item),
              );
            },
          ),
        );
      }),
    );
  }
}
