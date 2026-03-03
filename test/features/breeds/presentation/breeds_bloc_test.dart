import 'package:bloc_test/bloc_test.dart';
import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:cat_directory_app/features/breeds/domain/usecases/get_breeds_usecase.dart';
import 'package:cat_directory_app/features/breeds/presentation/bloc/breeds_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_test/flutter_test.dart';

class MockGetBreedsUseCase extends Mock implements GetBreedsUseCase {}

const tBreed = Breed(
  id: 'abys',
  name: 'Abyssinian',
  origin: 'Egypt',
  description: 'Active and playful',
  temperament: 'Active, Energetic',
  lifeSpan: '14 - 15',
  countryCode: 'EG',
);

final tBreeds = List.generate(10, (i) => Breed(
  id: 'breed_$i',
  name: 'Breed $i',
  origin: 'Origin',
  description: 'Desc',
  temperament: 'Temp',
  lifeSpan: '10',
));

void main() {
  late BreedsBloc bloc;
  late MockGetBreedsUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetBreedsUseCase();
    bloc = BreedsBloc(mockUseCase);
  });

  tearDown(() => bloc.close());

  group('LoadBreeds', () {
    blocTest<BreedsBloc, BreedsState>(
      'emits [loading, success] on successful load',
      build: () {
        when(() => mockUseCase(page: 0, limit: 10))
            .thenAnswer((_) async => Right(tBreeds));
        return bloc;
      },
      act: (b) => b.add(const LoadBreeds()),
      expect: () => [
        const BreedsState.initial().copyWith(status: BreedsStatus.loading),
        BreedsState(
          status: BreedsStatus.success,
          breeds: tBreeds,
          allBreeds: tBreeds,
          currentPage: 0,
          hasReachedMax: false,
        ),
      ],
    );

    blocTest<BreedsBloc, BreedsState>(
      'emits [loading, failure] on network error',
      build: () {
        when(() => mockUseCase(page: 0, limit: 10))
            .thenAnswer((_) async => const Left(NetworkFailure()));
        return bloc;
      },
      act: (b) => b.add(const LoadBreeds()),
      expect: () => [
        const BreedsState.initial().copyWith(status: BreedsStatus.loading),
        const BreedsState.initial().copyWith(
          status: BreedsStatus.failure,
          failure: NetworkFailure(),
        ),
      ],
    );

    blocTest<BreedsBloc, BreedsState>(
      'sets hasReachedMax when fewer than limit returned',
      build: () {
        when(() => mockUseCase(page: 0, limit: 10))
            .thenAnswer((_) async => Right([tBreed]));
        return bloc;
      },
      act: (b) => b.add(const LoadBreeds()),
      expect: () => [
        const BreedsState.initial().copyWith(status: BreedsStatus.loading),
        BreedsState(
          status: BreedsStatus.success,
          breeds: [tBreed],
          allBreeds: [tBreed],
          currentPage: 0,
          hasReachedMax: true,
        ),
      ],
    );
  });

  group('LoadMoreBreeds', () {
    blocTest<BreedsBloc, BreedsState>(
      'accumulates breeds on successful pagination without overwriting',
      build: () {
        when(() => mockUseCase(page: 0, limit: 10))
            .thenAnswer((_) async => Right(tBreeds));
        when(() => mockUseCase(page: 1, limit: 10))
            .thenAnswer((_) async => Right([tBreed]));
        return bloc;
      },
      act: (b) => b
        ..add(const LoadBreeds())
        ..add(const LoadMoreBreeds()),
      skip: 2,
      expect: () => [
        isA<BreedsState>().having((s) => s.status, 'status', BreedsStatus.loadingMore),
        isA<BreedsState>()
            .having((s) => s.status, 'status', BreedsStatus.success)
            .having((s) => s.breeds.length, 'breeds count', 11)
            .having((s) => s.currentPage, 'page', 1),
      ],
    );

    blocTest<BreedsBloc, BreedsState>(
      'does not call API if hasReachedMax is true',
      build: () {
        when(() => mockUseCase(page: 0, limit: 10))
            .thenAnswer((_) async => Right([tBreed])); // only 1, so hasReachedMax
        return bloc;
      },
      act: (b) => b
        ..add(const LoadBreeds())
        ..add(const LoadMoreBreeds()),
      verify: (_) => verify(() => mockUseCase(page: 0, limit: 10)).called(1),
    );
  });

  group('RefreshBreeds', () {
    blocTest<BreedsBloc, BreedsState>(
      'clears existing state and reloads from page 0',
      build: () {
        when(() => mockUseCase(page: 0, limit: 10))
            .thenAnswer((_) async => Right(tBreeds));
        return bloc;
      },
      seed: () => BreedsState(
        status: BreedsStatus.success,
        breeds: tBreeds,
        allBreeds: tBreeds,
        currentPage: 3,
        hasReachedMax: false,
      ),
      act: (b) => b.add(const RefreshBreeds()),
      expect: () => [
        isA<BreedsState>().having((s) => s.status, 'status', BreedsStatus.loading),
        isA<BreedsState>()
            .having((s) => s.status, 'status', BreedsStatus.success)
            .having((s) => s.currentPage, 'page reset to 0', 0),
      ],
    );
  });

  group('SearchBreeds', () {
    blocTest<BreedsBloc, BreedsState>(
      'filters breeds in memory without calling the API',
      build: () => bloc,
      seed: () => BreedsState(
        status: BreedsStatus.success,
        breeds: tBreeds,
        allBreeds: tBreeds,
        currentPage: 0,
        hasReachedMax: false,
      ),
      act: (b) => b.add(const SearchBreeds('Breed 1')),
      expect: () => [
        isA<BreedsState>()
            .having((s) => s.breeds.length, 'filtered count', 1)
            .having((s) => s.query, 'query stored', 'Breed 1'),
      ],
      verify: (_) => verifyNever(() => mockUseCase(page: any(named: 'page'), limit: any(named: 'limit'))),
    );

    blocTest<BreedsBloc, BreedsState>(
      'clears filter when query is empty',
      build: () => bloc,
      seed: () => BreedsState(
        status: BreedsStatus.success,
        breeds: [tBreeds.first],
        allBreeds: tBreeds,
        currentPage: 0,
        hasReachedMax: false,
        query: 'Breed 0',
      ),
      act: (b) => b.add(const SearchBreeds('')),
      expect: () => [
        isA<BreedsState>().having((s) => s.breeds.length, 'all breeds', 10),
      ],
    );
  });
}
