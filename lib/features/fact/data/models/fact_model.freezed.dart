// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fact_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

FactModel _$FactModelFromJson(Map<String, dynamic> json) {
  return _FactModel.fromJson(json);
}

/// @nodoc
mixin _$FactModel {
  @JsonKey(name: 'fact')
  String get text => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $FactModelCopyWith<FactModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FactModelCopyWith<$Res> {
  factory $FactModelCopyWith(FactModel value, $Res Function(FactModel) then) =
      _$FactModelCopyWithImpl<$Res, FactModel>;
  @useResult
  $Res call({@JsonKey(name: 'fact') String text});
}

/// @nodoc
class _$FactModelCopyWithImpl<$Res, $Val extends FactModel>
    implements $FactModelCopyWith<$Res> {
  _$FactModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
  }) {
    return _then(_value.copyWith(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FactModelImplCopyWith<$Res>
    implements $FactModelCopyWith<$Res> {
  factory _$$FactModelImplCopyWith(
          _$FactModelImpl value, $Res Function(_$FactModelImpl) then) =
      __$$FactModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({@JsonKey(name: 'fact') String text});
}

/// @nodoc
class __$$FactModelImplCopyWithImpl<$Res>
    extends _$FactModelCopyWithImpl<$Res, _$FactModelImpl>
    implements _$$FactModelImplCopyWith<$Res> {
  __$$FactModelImplCopyWithImpl(
      _$FactModelImpl _value, $Res Function(_$FactModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
  }) {
    return _then(_$FactModelImpl(
      text: null == text
          ? _value.text
          : text // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FactModelImpl implements _FactModel {
  const _$FactModelImpl({@JsonKey(name: 'fact') required this.text});

  factory _$FactModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$FactModelImplFromJson(json);

  @override
  @JsonKey(name: 'fact')
  final String text;

  @override
  String toString() {
    return 'FactModel(text: $text)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FactModelImpl &&
            (identical(other.text, text) || other.text == text));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, text);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$FactModelImplCopyWith<_$FactModelImpl> get copyWith =>
      __$$FactModelImplCopyWithImpl<_$FactModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FactModelImplToJson(
      this,
    );
  }
}

abstract class _FactModel implements FactModel {
  const factory _FactModel(
      {@JsonKey(name: 'fact') required final String text}) = _$FactModelImpl;

  factory _FactModel.fromJson(Map<String, dynamic> json) =
      _$FactModelImpl.fromJson;

  @override
  @JsonKey(name: 'fact')
  String get text;
  @override
  @JsonKey(ignore: true)
  _$$FactModelImplCopyWith<_$FactModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
