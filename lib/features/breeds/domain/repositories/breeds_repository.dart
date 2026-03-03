import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:fpdart/fpdart.dart';

abstract class BreedsRepository {
  Future<Either<Failure, List<Breed>>> getBreeds({required int page, int limit = 10});
}
