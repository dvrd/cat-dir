import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:cat_directory_app/core/error/failures.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:cat_directory_app/features/breeds/domain/usecases/get_breeds_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'breeds_event.dart';
part 'breeds_state.dart';

class BreedsBloc extends Bloc<BreedsEvent, BreedsState> {
  final GetBreedsUseCase _getBreedsUseCase;
  static const int _pageSize = 10;

  BreedsBloc(this._getBreedsUseCase) : super(const BreedsState.initial()) {
    on<LoadBreeds>(_onLoadBreeds, transformer: droppable());
    on<LoadMoreBreeds>(_onLoadMoreBreeds, transformer: droppable());
    on<RefreshBreeds>(_onRefreshBreeds);
    on<SearchBreeds>(_onSearchBreeds);
  }

  Future<void> _onLoadBreeds(LoadBreeds event, Emitter<BreedsState> emit) async {
    emit(state.copyWith(status: BreedsStatus.loading));
    final result = await _getBreedsUseCase(page: 0, limit: _pageSize);
    result.fold(
      (failure) => emit(state.copyWith(
        status: BreedsStatus.failure,
        failure: failure,
      )),
      (breeds) => emit(state.copyWith(
        status: BreedsStatus.success,
        breeds: breeds,
        allBreeds: breeds,
        currentPage: 0,
        hasReachedMax: breeds.length < _pageSize,
        failure: null,
      )),
    );
  }

  Future<void> _onLoadMoreBreeds(LoadMoreBreeds event, Emitter<BreedsState> emit) async {
    if (state.hasReachedMax || state.status == BreedsStatus.loadingMore) return;

    emit(state.copyWith(status: BreedsStatus.loadingMore));
    final nextPage = state.currentPage + 1;
    final result = await _getBreedsUseCase(page: nextPage, limit: _pageSize);
    result.fold(
      (failure) => emit(state.copyWith(
        status: BreedsStatus.failure,
        failure: failure,
      )),
      (newBreeds) {
        final accumulated = [...state.allBreeds, ...newBreeds];
        emit(state.copyWith(
          status: BreedsStatus.success,
          breeds: state.query.isEmpty ? accumulated : _filter(accumulated, state.query),
          allBreeds: accumulated,
          currentPage: nextPage,
          hasReachedMax: newBreeds.length < _pageSize,
          failure: null,
        ));
      },
    );
  }

  Future<void> _onRefreshBreeds(RefreshBreeds event, Emitter<BreedsState> emit) async {
    emit(const BreedsState.initial().copyWith(status: BreedsStatus.loading));
    final result = await _getBreedsUseCase(page: 0, limit: _pageSize);
    result.fold(
      (failure) => emit(state.copyWith(
        status: BreedsStatus.failure,
        failure: failure,
      )),
      (breeds) => emit(state.copyWith(
        status: BreedsStatus.success,
        breeds: breeds,
        allBreeds: breeds,
        currentPage: 0,
        hasReachedMax: breeds.length < _pageSize,
        failure: null,
      )),
    );
  }

  void _onSearchBreeds(SearchBreeds event, Emitter<BreedsState> emit) {
    final filtered = event.query.isEmpty
        ? state.allBreeds
        : _filter(state.allBreeds, event.query);
    emit(state.copyWith(
      breeds: filtered,
      query: event.query,
    ));
  }

  List<Breed> _filter(List<Breed> breeds, String query) {
    final q = query.toLowerCase();
    return breeds.where((b) => b.name.toLowerCase().contains(q)).toList();
  }
}
