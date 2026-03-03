import 'dart:convert';

import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/core/network/network_exception.dart';
import 'package:cat_directory_app/features/breeds/data/datasources/breeds_remote_datasource.dart';
import 'package:cat_directory_app/features/breeds/data/models/breed_model.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:cat_directory_app/features/breeds/domain/repositories/breeds_repository.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive/hive.dart';

class BreedsRepositoryImpl implements BreedsRepository {
  final BreedsRemoteDataSource remoteDataSource;
  final Box<String> cacheBox;

  BreedsRepositoryImpl({
    required this.remoteDataSource,
    required this.cacheBox,
  });

  @override
  Future<Either<Failure, List<Breed>>> getBreeds({
    required int page,
    int limit = 10,
  }) async {
    try {
      final models = await remoteDataSource.getBreeds(page: page, limit: limit);
      final breeds = models.map((m) => m.toEntity()).toList();

      // Cache first page for offline access
      if (page == 0) {
        final json = jsonEncode(models.map((m) => m.toJson()).toList());
        await cacheBox.put('breeds_page_0', json);
      }

      return Right(breeds);
    } on DioException catch (e) {
      // Try cache fallback for first page
      if (page == 0) {
        final cached = _getCached();
        if (cached != null) return Right(cached);
      }
      return Left(dioExceptionToFailure(e));
    } catch (e) {
      // Try cache fallback for first page
      if (page == 0) {
        final cached = _getCached();
        if (cached != null) return Right(cached);
      }
      return Left(UnknownFailure(e.toString()));
    }
  }

  List<Breed>? _getCached() {
    final cached = cacheBox.get('breeds_page_0');
    if (cached == null) return null;
    try {
      final list = jsonDecode(cached) as List<dynamic>;
      return list
          .map((e) => BreedModel.fromJson(e as Map<String, dynamic>).toEntity())
          .toList();
    } catch (_) {
      return null;
    }
  }
}
