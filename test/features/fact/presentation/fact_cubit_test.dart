import 'package:bloc_test/bloc_test.dart';
import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/fact/domain/entities/fact.dart';
import 'package:cat_directory_app/features/fact/domain/usecases/get_fact_usecase.dart';
import 'package:cat_directory_app/features/fact/presentation/cubit/fact_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_test/flutter_test.dart';

class MockGetFactUseCase extends Mock implements GetFactUseCase {}

void main() {
  late FactCubit cubit;
  late MockGetFactUseCase mockUseCase;

  const tFact = Fact(text: 'Cats sleep 16 hours a day');
  const tBreedId = 'abys';

  setUp(() {
    mockUseCase = MockGetFactUseCase();
    cubit = FactCubit(mockUseCase);
  });

  tearDown(() => cubit.close());

  group('loadFact', () {
    blocTest<FactCubit, FactState>(
      'emits [loading, loaded] on success',
      build: () {
        when(() => mockUseCase(tBreedId))
            .thenAnswer((_) async => const Right(tFact));
        return cubit;
      },
      act: (c) => c.loadFact(tBreedId),
      expect: () => [
        const FactState.loading(),
        const FactState.loaded(tFact),
      ],
    );

    blocTest<FactCubit, FactState>(
      'emits [loading, failure] on error',
      build: () {
        when(() => mockUseCase(tBreedId))
            .thenAnswer((_) async => const Left(NetworkFailure()));
        return cubit;
      },
      act: (c) => c.loadFact(tBreedId),
      expect: () => [
        const FactState.loading(),
        const FactState.failure(NetworkFailure()),
      ],
    );
  });
}
