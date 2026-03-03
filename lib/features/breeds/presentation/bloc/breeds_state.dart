part of 'breeds_bloc.dart';

enum BreedsStatus { initial, loading, loadingMore, success, failure }

class BreedsState extends Equatable {
  final BreedsStatus status;
  final List<Breed> breeds;
  final List<Breed> allBreeds;
  final int currentPage;
  final bool hasReachedMax;
  final Failure? failure;
  final String query;

  const BreedsState({
    required this.status,
    required this.breeds,
    required this.allBreeds,
    required this.currentPage,
    required this.hasReachedMax,
    this.failure,
    this.query = '',
  });

  const BreedsState.initial()
      : status = BreedsStatus.initial,
        breeds = const [],
        allBreeds = const [],
        currentPage = 0,
        hasReachedMax = false,
        failure = null,
        query = '';

  BreedsState copyWith({
    BreedsStatus? status,
    List<Breed>? breeds,
    List<Breed>? allBreeds,
    int? currentPage,
    bool? hasReachedMax,
    Failure? failure,
    String? query,
  }) {
    return BreedsState(
      status: status ?? this.status,
      breeds: breeds ?? this.breeds,
      allBreeds: allBreeds ?? this.allBreeds,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      failure: failure,
      query: query ?? this.query,
    );
  }

  @override
  List<Object?> get props => [status, breeds, allBreeds, currentPage, hasReachedMax, failure, query];
}
