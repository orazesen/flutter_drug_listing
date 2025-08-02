import 'package:freezed_annotation/freezed_annotation.dart';

part 'drug_field_model.freezed.dart';
part 'drug_field_model.g.dart';

@freezed
class DrugFieldModel with _$DrugFieldModel {
  const factory DrugFieldModel({
    int? id,
    String? locale,
    @JsonKey(name: 'field_1') String? field1,
    @JsonKey(name: 'field_2') String? field2,
    @JsonKey(name: 'field_3') String? field3,
    @JsonKey(name: 'field_4') String? field4,
    @JsonKey(name: 'field_5') String? field5,
    @JsonKey(name: 'field_6') String? field6,
    @JsonKey(name: 'field_7') String? field7,
    @JsonKey(name: 'field_8') String? field8,
    @JsonKey(name: 'field_9') String? field9,
    @JsonKey(name: 'field_10') String? field10,
    @JsonKey(name: 'field_11') String? field11,
    @JsonKey(name: 'field_12') String? field12,
    @JsonKey(name: 'field_13') String? field13,
    @JsonKey(name: 'field_14') String? field14,
    @JsonKey(name: 'field_15') String? field15,
    @JsonKey(name: 'field_16') String? field16,
    @JsonKey(name: 'field_17') String? field17,
    @JsonKey(name: 'field_18') String? field18,
    @JsonKey(name: 'item_id') int? itemId,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _DrugFieldModel;
  factory DrugFieldModel.fromJson(Map<String, Object?> json) =>
      _$DrugFieldModelFromJson(json);
}
