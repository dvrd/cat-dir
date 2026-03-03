import 'dart:convert';

import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'breed_model.freezed.dart';
part 'breed_model.g.dart';

@freezed
class BreedModel with _$BreedModel {
  const factory BreedModel({
    required String id,
    required String name,
    required String origin,
    required String description,
    required String temperament,
    @JsonKey(name: 'life_span') required String lifeSpan,
    @JsonKey(name: 'image') BreedImageModel? image,
    @JsonKey(name: 'country_code') String? countryCode,
    @JsonKey(name: 'coat_length') int? coatLength,
  }) = _BreedModel;

  factory BreedModel.fromJson(Map<String, dynamic> json) => _$BreedModelFromJson(json);
}

@freezed
class BreedImageModel with _$BreedImageModel {
  const factory BreedImageModel({
    required String url,
  }) = _BreedImageModel;

  factory BreedImageModel.fromJson(Map<String, dynamic> json) => _$BreedImageModelFromJson(json);
}

extension BreedModelX on BreedModel {
  Breed toEntity() => Breed(
        id: id,
        name: name,
        origin: origin,
        description: description,
        temperament: temperament,
        lifeSpan: lifeSpan,
        imageUrl: image?.url,
        countryCode: countryCode,
        coatLength: coatLength,
      );

  String toJsonString() => jsonEncode(toJson());

  static BreedModel fromJsonString(String jsonString) =>
      BreedModel.fromJson(jsonDecode(jsonString) as Map<String, dynamic>);
}
