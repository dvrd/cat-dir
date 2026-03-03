part of 'breeds_bloc.dart';

abstract class BreedsEvent extends Equatable {
  const BreedsEvent();

  @override
  List<Object?> get props => [];
}

class LoadBreeds extends BreedsEvent {
  const LoadBreeds();
}

class LoadMoreBreeds extends BreedsEvent {
  const LoadMoreBreeds();
}

class RefreshBreeds extends BreedsEvent {
  const RefreshBreeds();
}

class SearchBreeds extends BreedsEvent {
  final String query;
  const SearchBreeds(this.query);

  @override
  List<Object?> get props => [query];
}
