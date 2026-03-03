import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/breeds/data/datasources/breeds_remote_datasource.dart';
import 'package:cat_directory_app/features/breeds/data/models/breed_model.dart';
import 'package:cat_directory_app/features/breeds/data/repositories/breeds_repository_impl.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:hive/hive.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_test/flutter_test.dart';

class MockBreedsRemoteDataSource extends Mock implements BreedsRemoteDataSource {}
class MockHiveBox extends Mock implements Box<String> {}

void main() {
  late BreedsRepositoryImpl repository;
  late MockBreedsRemoteDataSource mockDataSource;
  late MockHiveBox mockBox;

  final tBreedModels = [
    const BreedModel(
      id: 'abys',
      name: 'Abyssinian',
      origin: 'Egypt',
      description: 'Active and playful',
      temperament: 'Active, Energetic',
      lifeSpan: '14 - 15',
      countryCode: 'EG',
      coatLength: 1,
    ),
  ];

  setUp(() {
    mockDataSource = MockBreedsRemoteDataSource();
    mockBox = MockHiveBox();
    repository = BreedsRepositoryImpl(
      remoteDataSource: mockDataSource,
      cacheBox: mockBox,
    );
  });

  group('getBreeds', () {
    test('returns Right(breeds) on successful 200 response', () async {
      when(() => mockDataSource.getBreeds(page: 0, limit: 10))
          .thenAnswer((_) async => tBreedModels);
      when(() => mockBox.put(any(), any())).thenAnswer((_) async {});

      final result = await repository.getBreeds(page: 0);

      expect(result, isA<Right<Failure, List<Breed>>>());
      result.fold(
        (_) => fail('Expected Right'),
        (breeds) => expect(breeds.length, 1),
      );
    });

    test('returns Left(NetworkFailure) on connection error', () async {
      when(() => mockDataSource.getBreeds(page: 0, limit: 10)).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionError,
        ),
      );

      final result = await repository.getBreeds(page: 0);

      expect(result, isA<Left<Failure, List<Breed>>>());
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (_) => fail('Expected Left'),
      );
    });

    test('returns Left(ServerFailure) on 404 response', () async {
      when(() => mockDataSource.getBreeds(page: 0, limit: 10)).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.badResponse,
          response: Response(
            requestOptions: RequestOptions(),
            statusCode: 404,
          ),
        ),
      );

      final result = await repository.getBreeds(page: 0);

      expect(result, isA<Left<Failure, List<Breed>>>());
      result.fold(
        (failure) => expect(failure, isA<ServerFailure>()),
        (_) => fail('Expected Left'),
      );
    });

    test('returns cached data when available and network fails', () async {
      const cachedJson = '[{"id":"abys","name":"Abyssinian","origin":"Egypt",'
          '"description":"Active","temperament":"Active","life_span":"14 - 15",'
          '"country_code":"EG","coat_length":1}]';
      when(() => mockBox.get('breeds_page_0')).thenReturn(cachedJson);
      when(() => mockDataSource.getBreeds(page: 0, limit: 10)).thenThrow(
        DioException(
          requestOptions: RequestOptions(),
          type: DioExceptionType.connectionError,
        ),
      );

      final result = await repository.getBreeds(page: 0);

      expect(result, isA<Right<Failure, List<Breed>>>());
    });
  });
}
