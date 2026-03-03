import 'dart:convert';

import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'breed_model.freezed.dart';
part 'breed_model.g.dart';

@freezed
class BreedModel with _$BreedModel {
  const factory BreedModel({
    required String breed,
    required String country,
    required String origin,
    required String coat,
    required String pattern,
    String? imageUrl,
  }) = _BreedModel;

  factory BreedModel.fromJson(Map<String, dynamic> json) => _$BreedModelFromJson(json);
}

extension BreedModelX on BreedModel {
  // Use breed name as ID (slugified)
  String get id => breed.toLowerCase().replaceAll(' ', '_');

  Breed toEntity() => Breed(
        id: id,
        name: breed,
        country: country,
        origin: origin,
        coat: coat,
        pattern: pattern,
        imageUrl: imageUrl,
      );

  String toJsonString() => jsonEncode(toJson());

  static BreedModel fromJsonString(String jsonString) =>
      BreedModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
}
