import 'package:bloc/bloc.dart';
import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/fact/domain/entities/fact.dart';
import 'package:cat_directory_app/features/fact/domain/usecases/get_fact_usecase.dart';
import 'package:equatable/equatable.dart';

part 'fact_state.dart';

class FactCubit extends Cubit<FactState> {
  final GetFactUseCase _getFactUseCase;

  FactCubit(this._getFactUseCase) : super(const FactState.initial());

  Future<void> loadFact(String breedId) async {
    emit(const FactState.loading());
    final result = await _getFactUseCase(breedId);
    result.fold(
      (failure) => emit(FactState.failure(failure)),
      (fact) => emit(FactState.loaded(fact)),
    );
  }
}
