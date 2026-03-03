import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/fact/domain/entities/fact.dart';
import 'package:fpdart/fpdart.dart';

abstract class FactRepository {
  Future<Either<Failure, Fact>> getFact(String breedId);
}
