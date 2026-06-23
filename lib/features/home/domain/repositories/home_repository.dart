// lib/features/home/domain/repositories/home_repository.dart
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/home_entity.dart';

abstract class HomeRepository {
  Future<Either<Failure, List<HomeEntity>>> getHomeList({int page, int limit});
  Future<Either<Failure, HomeEntity>> getHomeDetail(String id);
}
