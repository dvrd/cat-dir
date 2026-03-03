part of 'fact_cubit.dart';

enum FactStatus { initial, loading, loaded, failure }

class FactState extends Equatable {
  final FactStatus status;
  final Fact? fact;
  final Failure? failure;

  const FactState({
    required this.status,
    this.fact,
    this.failure,
  });

  const FactState.initial() : status = FactStatus.initial, fact = null, failure = null;
  const FactState.loading() : status = FactStatus.loading, fact = null, failure = null;
  const FactState.loaded(Fact f) : status = FactStatus.loaded, fact = f, failure = null;
  const FactState.failure(Failure e) : status = FactStatus.failure, fact = null, failure = e;

  @override
  List<Object?> get props => [status, fact, failure];
}
