import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:models/src/models/drug_field/drug_field_model.dart';

part 'drug_model.freezed.dart';
part 'drug_model.g.dart';

@freezed
class DrugModel with _$DrugModel {
  const factory DrugModel({
    int? id,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
    List<DrugFieldModel?>? fields,
  }) = _DrugModel;
  factory DrugModel.fromJson(Map<String, Object?> json) =>
      _$DrugModelFromJson(json);
}
