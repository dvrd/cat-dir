// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'breed_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BreedModel _$BreedModelFromJson(Map<String, dynamic> json) {
  return _BreedModel.fromJson(json);
}

/// @nodoc
mixin _$BreedModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get origin => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get temperament => throw _privateConstructorUsedError;
  @JsonKey(name: 'life_span')
  String get lifeSpan => throw _privateConstructorUsedError;
  @JsonKey(name: 'image')
  BreedImageModel? get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'country_code')
  String? get countryCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'coat_length')
  int? get coatLength => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BreedModelCopyWith<BreedModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BreedModelCopyWith<$Res> {
  factory $BreedModelCopyWith(
          BreedModel value, $Res Function(BreedModel) then) =
      _$BreedModelCopyWithImpl<$Res, BreedModel>;
  @useResult
  $Res call(
      {String id,
      String name,
      String origin,
      String description,
      String temperament,
      @JsonKey(name: 'life_span') String lifeSpan,
      @JsonKey(name: 'image') BreedImageModel? image,
      @JsonKey(name: 'country_code') String? countryCode,
      @JsonKey(name: 'coat_length') int? coatLength});

  $BreedImageModelCopyWith<$Res>? get image;
}

/// @nodoc
class _$BreedModelCopyWithImpl<$Res, $Val extends BreedModel>
    implements $BreedModelCopyWith<$Res> {
  _$BreedModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? origin = null,
    Object? description = null,
    Object? temperament = null,
    Object? lifeSpan = null,
    Object? image = freezed,
    Object? countryCode = freezed,
    Object? coatLength = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      origin: null == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      temperament: null == temperament
          ? _value.temperament
          : temperament // ignore: cast_nullable_to_non_nullable
              as String,
      lifeSpan: null == lifeSpan
          ? _value.lifeSpan
          : lifeSpan // ignore: cast_nullable_to_non_nullable
              as String,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as BreedImageModel?,
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coatLength: freezed == coatLength
          ? _value.coatLength
          : coatLength // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $BreedImageModelCopyWith<$Res>? get image {
    if (_value.image == null) {
      return null;
    }

    return $BreedImageModelCopyWith<$Res>(_value.image!, (value) {
      return _then(_value.copyWith(image: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$BreedModelImplCopyWith<$Res>
    implements $BreedModelCopyWith<$Res> {
  factory _$$BreedModelImplCopyWith(
          _$BreedModelImpl value, $Res Function(_$BreedModelImpl) then) =
      __$$BreedModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String name,
      String origin,
      String description,
      String temperament,
      @JsonKey(name: 'life_span') String lifeSpan,
      @JsonKey(name: 'image') BreedImageModel? image,
      @JsonKey(name: 'country_code') String? countryCode,
      @JsonKey(name: 'coat_length') int? coatLength});

  @override
  $BreedImageModelCopyWith<$Res>? get image;
}

/// @nodoc
class __$$BreedModelImplCopyWithImpl<$Res>
    extends _$BreedModelCopyWithImpl<$Res, _$BreedModelImpl>
    implements _$$BreedModelImplCopyWith<$Res> {
  __$$BreedModelImplCopyWithImpl(
      _$BreedModelImpl _value, $Res Function(_$BreedModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? origin = null,
    Object? description = null,
    Object? temperament = null,
    Object? lifeSpan = null,
    Object? image = freezed,
    Object? countryCode = freezed,
    Object? coatLength = freezed,
  }) {
    return _then(_$BreedModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      origin: null == origin
          ? _value.origin
          : origin // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      temperament: null == temperament
          ? _value.temperament
          : temperament // ignore: cast_nullable_to_non_nullable
              as String,
      lifeSpan: null == lifeSpan
          ? _value.lifeSpan
          : lifeSpan // ignore: cast_nullable_to_non_nullable
              as String,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as BreedImageModel?,
      countryCode: freezed == countryCode
          ? _value.countryCode
          : countryCode // ignore: cast_nullable_to_non_nullable
              as String?,
      coatLength: freezed == coatLength
          ? _value.coatLength
          : coatLength // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BreedModelImpl implements _BreedModel {
  const _$BreedModelImpl(
      {required this.id,
      required this.name,
      required this.origin,
      required this.description,
      required this.temperament,
      @JsonKey(name: 'life_span') required this.lifeSpan,
      @JsonKey(name: 'image') this.image,
      @JsonKey(name: 'country_code') this.countryCode,
      @JsonKey(name: 'coat_length') this.coatLength});

  factory _$BreedModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BreedModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String origin;
  @override
  final String description;
  @override
  final String temperament;
  @override
  @JsonKey(name: 'life_span')
  final String lifeSpan;
  @override
  @JsonKey(name: 'image')
  final BreedImageModel? image;
  @override
  @JsonKey(name: 'country_code')
  final String? countryCode;
  @override
  @JsonKey(name: 'coat_length')
  final int? coatLength;

  @override
  String toString() {
    return 'BreedModel(id: $id, name: $name, origin: $origin, description: $description, temperament: $temperament, lifeSpan: $lifeSpan, image: $image, countryCode: $countryCode, coatLength: $coatLength)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BreedModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.temperament, temperament) ||
                other.temperament == temperament) &&
            (identical(other.lifeSpan, lifeSpan) ||
                other.lifeSpan == lifeSpan) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.countryCode, countryCode) ||
                other.countryCode == countryCode) &&
            (identical(other.coatLength, coatLength) ||
                other.coatLength == coatLength));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, origin, description,
      temperament, lifeSpan, image, countryCode, coatLength);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BreedModelImplCopyWith<_$BreedModelImpl> get copyWith =>
      __$$BreedModelImplCopyWithImpl<_$BreedModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BreedModelImplToJson(
      this,
    );
  }
}

abstract class _BreedModel implements BreedModel {
  const factory _BreedModel(
      {required final String id,
      required final String name,
      required final String origin,
      required final String description,
      required final String temperament,
      @JsonKey(name: 'life_span') required final String lifeSpan,
      @JsonKey(name: 'image') final BreedImageModel? image,
      @JsonKey(name: 'country_code') final String? countryCode,
      @JsonKey(name: 'coat_length') final int? coatLength}) = _$BreedModelImpl;

  factory _BreedModel.fromJson(Map<String, dynamic> json) =
      _$BreedModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get origin;
  @override
  String get description;
  @override
  String get temperament;
  @override
  @JsonKey(name: 'life_span')
  String get lifeSpan;
  @override
  @JsonKey(name: 'image')
  BreedImageModel? get image;
  @override
  @JsonKey(name: 'country_code')
  String? get countryCode;
  @override
  @JsonKey(name: 'coat_length')
  int? get coatLength;
  @override
  @JsonKey(ignore: true)
  _$$BreedModelImplCopyWith<_$BreedModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BreedImageModel _$BreedImageModelFromJson(Map<String, dynamic> json) {
  return _BreedImageModel.fromJson(json);
}

/// @nodoc
mixin _$BreedImageModel {
  String get url => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BreedImageModelCopyWith<BreedImageModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BreedImageModelCopyWith<$Res> {
  factory $BreedImageModelCopyWith(
          BreedImageModel value, $Res Function(BreedImageModel) then) =
      _$BreedImageModelCopyWithImpl<$Res, BreedImageModel>;
  @useResult
  $Res call({String url});
}

/// @nodoc
class _$BreedImageModelCopyWithImpl<$Res, $Val extends BreedImageModel>
    implements $BreedImageModelCopyWith<$Res> {
  _$BreedImageModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BreedImageModelImplCopyWith<$Res>
    implements $BreedImageModelCopyWith<$Res> {
  factory _$$BreedImageModelImplCopyWith(_$BreedImageModelImpl value,
          $Res Function(_$BreedImageModelImpl) then) =
      __$$BreedImageModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String url});
}

/// @nodoc
class __$$BreedImageModelImplCopyWithImpl<$Res>
    extends _$BreedImageModelCopyWithImpl<$Res, _$BreedImageModelImpl>
    implements _$$BreedImageModelImplCopyWith<$Res> {
  __$$BreedImageModelImplCopyWithImpl(
      _$BreedImageModelImpl _value, $Res Function(_$BreedImageModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
  }) {
    return _then(_$BreedImageModelImpl(
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BreedImageModelImpl implements _BreedImageModel {
  const _$BreedImageModelImpl({required this.url});

  factory _$BreedImageModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$BreedImageModelImplFromJson(json);

  @override
  final String url;

  @override
  String toString() {
    return 'BreedImageModel(url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BreedImageModelImpl &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, url);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BreedImageModelImplCopyWith<_$BreedImageModelImpl> get copyWith =>
      __$$BreedImageModelImplCopyWithImpl<_$BreedImageModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BreedImageModelImplToJson(
      this,
    );
  }
}

abstract class _BreedImageModel implements BreedImageModel {
  const factory _BreedImageModel({required final String url}) =
      _$BreedImageModelImpl;

  factory _BreedImageModel.fromJson(Map<String, dynamic> json) =
      _$BreedImageModelImpl.fromJson;

  @override
  String get url;
  @override
  @JsonKey(ignore: true)
  _$$BreedImageModelImplCopyWith<_$BreedImageModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
