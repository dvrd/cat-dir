import 'package:equatable/equatable.dart';

class Breed extends Equatable {
  final String id;
  final String name;
  final String country;
  final String origin;
  final String coat;
  final String pattern;
  final String? imageUrl;

  const Breed({
    required this.id,
    required this.name,
    required this.country,
    required this.origin,
    required this.coat,
    required this.pattern,
    this.imageUrl,
  });

  @override
  List<Object?> get props => [id, name, country, origin, coat, pattern, imageUrl];
}
