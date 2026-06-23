// lib/features/home/data/repositories/home_repository_impl.dart
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/api_endpoints.dart';
import '../../../../core/network/dio_client.dart';
import '../../domain/entities/home_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../models/home_model.dart';

class HomeRepositoryImpl implements HomeRepository {
  final DioClient _dioClient;

  HomeRepositoryImpl(this._dioClient);

  @override
  Future<Either<Failure, List<HomeEntity>>> getHomeList({
    int page = 1,
    int limit = 20,
  }) async {
    return _dioClient.get<List<HomeEntity>>(
      ApiEndpoints.Home.list,
      queryParameters: {
        'page': page,
        'limit': limit,
      },
      fromJson: (json) {
        if (json is List) {
          return json
              .map((item) => _toEntity(HomeModel.fromJson(item as Map<String, dynamic>)))
              .toList();
        }
        throw const FormatException('Expected list response');
      },
    );
  }

  @override
  Future<Either<Failure, HomeEntity>> getHomeDetail(String id) async {
    return _dioClient.get<HomeEntity>(
      ApiEndpoints.Home.detail(id),
      fromJson: (json) {
        return _toEntity(HomeModel.fromJson(json as Map<String, dynamic>));
      },
    );
  }

  HomeEntity _toEntity(HomeModel model) {
    return HomeEntity(
      id: model.id,
      title: model.title,
      description: model.description,
      imageUrl: model.imageUrl,
      createdAt: model.createdAt,
      tags: model.tags,
    );
  }
}
