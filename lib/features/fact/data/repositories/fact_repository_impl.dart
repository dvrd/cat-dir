import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/core/network/network_exception.dart';
import 'package:cat_directory_app/features/fact/data/datasources/fact_remote_datasource.dart';
import 'package:cat_directory_app/features/fact/data/models/fact_model.dart';
import 'package:cat_directory_app/features/fact/domain/entities/fact.dart';
import 'package:cat_directory_app/features/fact/domain/repositories/fact_repository.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

class FactRepositoryImpl implements FactRepository {
  final FactRemoteDataSource _dataSource;
  FactRepositoryImpl(this._dataSource);

  @override
  Future<Either<Failure, Fact>> getFact(String breedId) async {
    try {
      final model = await _dataSource.getFact(breedId);
      return Right(model.toEntity());
    } on DioException catch (e) {
      return Left(dioExceptionToFailure(e));
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
