// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drug_field_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DrugFieldModelImpl _$$DrugFieldModelImplFromJson(Map<String, dynamic> json) =>
    _$DrugFieldModelImpl(
      id: json['id'] as int?,
      locale: json['locale'] as String?,
      field1: json['field_1'] as String?,
      field2: json['field_2'] as String?,
      field3: json['field_3'] as String?,
      field4: json['field_4'] as String?,
      field5: json['field_5'] as String?,
      field6: json['field_6'] as String?,
      field7: json['field_7'] as String?,
      field8: json['field_8'] as String?,
      field9: json['field_9'] as String?,
      field10: json['field_10'] as String?,
      field11: json['field_11'] as String?,
      field12: json['field_12'] as String?,
      field13: json['field_13'] as String?,
      field14: json['field_14'] as String?,
      field15: json['field_15'] as String?,
      field16: json['field_16'] as String?,
      field17: json['field_17'] as String?,
      field18: json['field_18'] as String?,
      itemId: json['item_id'] as int?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$DrugFieldModelImplToJson(
        _$DrugFieldModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'locale': instance.locale,
      'field_1': instance.field1,
      'field_2': instance.field2,
      'field_3': instance.field3,
      'field_4': instance.field4,
      'field_5': instance.field5,
      'field_6': instance.field6,
      'field_7': instance.field7,
      'field_8': instance.field8,
      'field_9': instance.field9,
      'field_10': instance.field10,
      'field_11': instance.field11,
      'field_12': instance.field12,
      'field_13': instance.field13,
      'field_14': instance.field14,
      'field_15': instance.field15,
      'field_16': instance.field16,
      'field_17': instance.field17,
      'field_18': instance.field18,
      'item_id': instance.itemId,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
