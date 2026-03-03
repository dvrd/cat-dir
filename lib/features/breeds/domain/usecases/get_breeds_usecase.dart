import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:cat_directory_app/features/breeds/domain/repositories/breeds_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetBreedsUseCase {
  final BreedsRepository _repository;
  GetBreedsUseCase(this._repository);

  Future<Either<Failure, List<Breed>>> call({required int page, int limit = 10}) {
    return _repository.getBreeds(page: page, limit: limit);
  }
}
