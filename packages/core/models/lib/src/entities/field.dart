import 'package:models/models.dart';

class Field {
  final int id;
  final String locale;
  final String field1;
  final String field2;
  final String field3;
  final String field4;
  final String field5;
  final String field6;
  final String field7;
  final String field8;
  final String field9;
  final String field10;
  final String field11;
  final String field12;
  final String field13;
  final String field14;
  final String field15;
  final String field16;
  final String field17;
  final String field18;
  final int itemId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Field({
    required this.id,
    required this.locale,
    required this.field1,
    required this.field2,
    required this.field3,
    required this.field4,
    required this.field5,
    required this.field6,
    required this.field7,
    required this.field8,
    required this.field9,
    required this.field10,
    required this.field11,
    required this.field12,
    required this.field13,
    required this.field14,
    required this.field15,
    required this.field16,
    required this.field17,
    required this.field18,
    required this.itemId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Field.fromModel(DrugFieldModel? model) {
    return Field(
      id: model?.id ?? -1,
      locale: model?.locale ?? '--',
      field1: model?.field1 ?? '--',
      field2: model?.field2 ?? '--',
      field3: model?.field3 ?? '--',
      field4: model?.field4 ?? '--',
      field5: model?.field5 ?? '--',
      field6: model?.field6 ?? '--',
      field7: model?.field7 ?? '--',
      field8: model?.field8 ?? '--',
      field9: model?.field9 ?? '--',
      field10: model?.field10 ?? '--',
      field11: model?.field11 ?? '--',
      field12: model?.field12 ?? '--',
      field13: model?.field13 ?? '--',
      field14: model?.field14 ?? '--',
      field15: model?.field15 ?? '--',
      field16: model?.field16 ?? '--',
      field17: model?.field17 ?? '--',
      field18: model?.field18 ?? '--',
      itemId: model?.itemId ?? -1,
      createdAt: model?.createdAt ?? DateTime.now(),
      updatedAt: model?.updatedAt ?? DateTime.now(),
    );
  }

  DrugFieldModel toModel() {
    return DrugFieldModel(
      id: id,
      locale: locale,
      field1: field1,
      field2: field2,
      field3: field3,
      field4: field4,
      field5: field5,
      field6: field6,
      field7: field7,
      field8: field8,
      field9: field9,
      field10: field10,
      field11: field11,
      field12: field12,
      field13: field13,
      field14: field14,
      field15: field15,
      field16: field16,
      field17: field17,
      field18: field18,
      itemId: itemId,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
