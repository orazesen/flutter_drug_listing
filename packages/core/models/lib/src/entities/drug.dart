import 'package:models/models.dart';

class Drug {
  final int id;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, Field> fields;

  const Drug({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.fields,
  });

  factory Drug.fromModel(DrugModel model) {
    final fields = (model.fields ?? [])
        .map(
          (e) => Field.fromModel(e),
        )
        .toList();
    return Drug(
      id: model.id ?? -1,
      createdAt: model.createdAt ?? DateTime.now(),
      updatedAt: model.updatedAt ?? DateTime.now(),
      fields: {
        'ru': fields.firstWhere(
          (element) => element.locale == 'ru',
          orElse: () => fields.last,
        ),
        'tr': fields.firstWhere(
          (element) => element.locale == 'tm',
          orElse: () => fields.first,
        ),
      },
    );
  }

  DrugModel toModel() {
    return DrugModel(
      id: id,
      createdAt: createdAt,
      updatedAt: updatedAt,
      fields: [fields['ru'], fields['tm']].map((e) => e?.toModel()).toList(),
    );
  }

  Drug copyWith(
          {int? id,
          DateTime? createdAt,
          DateTime? updatedAt,
          Map<String, Field>? fields}) =>
      Drug(
          id: id ?? this.id,
          createdAt: createdAt ?? this.createdAt,
          updatedAt: updatedAt ?? this.updatedAt,
          fields: fields ?? this.fields);
}
