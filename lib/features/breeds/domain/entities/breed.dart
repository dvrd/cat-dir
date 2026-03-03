import 'package:equatable/equatable.dart';

class Breed extends Equatable {
  final String id;
  final String name;
  final String origin;
  final String description;
  final String temperament;
  final String lifeSpan;
  final String? imageUrl;
  final String? countryCode;
  final int? coatLength;

  const Breed({
    required this.id,
    required this.name,
    required this.origin,
    required this.description,
    required this.temperament,
    required this.lifeSpan,
    this.imageUrl,
    this.countryCode,
    this.coatLength,
  });

  @override
  List<Object?> get props => [id, name, origin, description, temperament, lifeSpan, imageUrl, countryCode, coatLength];
}
