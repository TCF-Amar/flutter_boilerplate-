// lib/features/home/presentation/controllers/home_controller.dart
import 'package:get/get.dart';

import '../../../../core/errors/failures.dart';
import '../../domain/entities/home_entity.dart';
import '../../domain/usecases/get_home_data_usecase.dart';

class HomeController extends GetxController {
  final GetHomeDataUseCase _getHomeDataUseCase;

  HomeController(this._getHomeDataUseCase);

  final homeList = <HomeEntity>[].obs;
  final isLoading = false.obs;
  final error = Rxn<Failure>();

  int _currentPage = 1;
  bool _hasReachedMax = false;
  bool _isLoadingMore = false;

  @override
  void onInit() {
    super.onInit();
    fetchHomeData();
  }

  Future<void> fetchHomeData() async {
    isLoading.value = true;
    error.value = null;
    _currentPage = 1;
    _hasReachedMax = false;

    final result = await _getHomeDataUseCase(page: _currentPage);
    result.fold(
      (failure) {
        error.value = failure;
        isLoading.value = false;
      },
      (list) {
        homeList.assignAll(list);
        isLoading.value = false;
        if (list.length < 20) {
          _hasReachedMax = true;
        }
      },
    );
  }

  Future<void> refreshData() async {
    error.value = null;
    _currentPage = 1;
    _hasReachedMax = false;
    _isLoadingMore = false;

    final result = await _getHomeDataUseCase(page: _currentPage);
    result.fold(
      (failure) {
        error.value = failure;
      },
      (list) {
        homeList.assignAll(list);
        if (list.length < 20) {
          _hasReachedMax = true;
        }
      },
    );
  }

  Future<void> loadMore() async {
    if (_hasReachedMax || _isLoadingMore || isLoading.value || error.value != null) return;

    _isLoadingMore = true;
    final nextPage = _currentPage + 1;

    final result = await _getHomeDataUseCase(page: nextPage);
    result.fold(
      (failure) {
        _isLoadingMore = false;
      },
      (newList) {
        _isLoadingMore = false;
        if (newList.isEmpty) {
          _hasReachedMax = true;
        } else {
          _currentPage = nextPage;
          homeList.addAll(newList);
          if (newList.length < 20) {
            _hasReachedMax = true;
          }
        }
      },
    );
  }
}
