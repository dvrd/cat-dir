import 'package:cat_directory_app/features/fact/domain/entities/fact.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'fact_model.freezed.dart';
part 'fact_model.g.dart';

@freezed
class FactModel with _$FactModel {
  const factory FactModel({
    @JsonKey(name: 'fact') required String text,
  }) = _FactModel;

  factory FactModel.fromJson(Map<String, dynamic> json) => _$FactModelFromJson(json);
}

extension FactModelX on FactModel {
  Fact toEntity() => Fact(text: text);
}
