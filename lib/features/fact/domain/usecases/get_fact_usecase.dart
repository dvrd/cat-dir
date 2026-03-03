import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/fact/domain/entities/fact.dart';
import 'package:cat_directory_app/features/fact/domain/repositories/fact_repository.dart';
import 'package:fpdart/fpdart.dart';

class GetFactUseCase {
  final FactRepository _repository;
  GetFactUseCase(this._repository);

  Future<Either<Failure, Fact>> call(String breedId) => _repository.getFact(breedId);
}
