// lib/features/home/domain/usecases/get_home_data_usecase.dart
import 'package:fpdart/fpdart.dart';
import '../../../../core/errors/failures.dart';
import '../entities/home_entity.dart';
import '../repositories/home_repository.dart';

class GetHomeDataUseCase {
  final HomeRepository _repository;

  const GetHomeDataUseCase(this._repository);

  Future<Either<Failure, List<HomeEntity>>> call({int page = 1, int limit = 20}) async {
    return _repository.getHomeList(page: page, limit: limit);
  }
}
