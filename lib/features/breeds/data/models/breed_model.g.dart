// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'breed_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BreedModelImpl _$$BreedModelImplFromJson(Map<String, dynamic> json) =>
    _$BreedModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      origin: json['origin'] as String,
      description: json['description'] as String,
      temperament: json['temperament'] as String,
      lifeSpan: json['life_span'] as String,
      image: json['image'] == null
          ? null
          : BreedImageModel.fromJson(json['image'] as Map<String, dynamic>),
      countryCode: json['country_code'] as String?,
      coatLength: (json['coat_length'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$BreedModelImplToJson(_$BreedModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'origin': instance.origin,
      'description': instance.description,
      'temperament': instance.temperament,
      'life_span': instance.lifeSpan,
      'image': instance.image,
      'country_code': instance.countryCode,
      'coat_length': instance.coatLength,
    };

_$BreedImageModelImpl _$$BreedImageModelImplFromJson(
        Map<String, dynamic> json) =>
    _$BreedImageModelImpl(
      url: json['url'] as String,
    );

Map<String, dynamic> _$$BreedImageModelImplToJson(
        _$BreedImageModelImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
    };
