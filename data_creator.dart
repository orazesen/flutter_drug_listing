import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:models/models.dart';

Future<void> main() async {
  try {
    final dataFile = File('assets/json/new_data.json');
    final content = await dataFile.readAsString();

    final json = jsonDecode(content);

    final list = json as List;

    final List<Drug> drugs = [];

    for (int i = 0; i < list.length; i++) {
      final currentMap = list[i] as Map<String, dynamic>;
      print(currentMap);
      final Field fieldRu = Field(
        id: 0,
        locale: 'ru',
        field1:
            (currentMap["Инструкции по применению препарата:"] as String?) ??
                '',
        field2: (currentMap["Торговое название препарата "] as String?) ?? '',
        field3: (currentMap[" Международное непатентованное наименование"]
                as String?) ??
            '',
        field4: (currentMap["Фармакотерапевтическая группа"] as String?) ?? '',
        field5: (currentMap[
                    "Состав, описание, форма выпуска (лекарственная форма, действующее вещество)"]
                as String?) ??
            '',
        field6: (currentMap["Показания к применению "] as String?) ?? '',
        field7: (currentMap[" Противопоказания"] as String?) ?? '',
        field8: (currentMap[
                    "Применение при беременности, в период грудного вскармливания, влияние на фертильность, рекомендации для пациентов детородного возраста "]
                as String?) ??
            '',
        field9: (currentMap[
                    "Особые группы пациентов (педиатрические, гериатрические, с сопутствующей патологией )"]
                as String?) ??
            '',
        field10: (currentMap["Способы применения и дозы (способ введения)"]
                as String?) ??
            '',
        field11: (currentMap["Побочные действия"] as String?) ?? '',
        field12: (currentMap["Передозировка (симптомы и методы лечения)"]
                as String?) ??
            '',
        field13: (currentMap[
                    "Взаимодействие с другими лекарственными веществами, коррекция дозы"]
                as String?) ??
            '',
        field14: (currentMap[" Особые указания"] as String?) ?? '',
        field15: (currentMap["Предупреждения "] as String?) ?? '',
        field16: (currentMap[
                    "Влияние на способность управлять транспортными средствами"]
                as String?) ??
            '',
        field17: (currentMap["Условия хранения"] as String?) ?? '',
        field18: (currentMap["Срок годности "].toString() as String?) ?? '',
        itemId: i,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      final Field fieldTm = Field(
        id: 1,
        locale: 'tm',
        field1:
            (currentMap["Инструкции по применению препарата:"] as String?) ??
                '',
        field2: (currentMap["Торговое название препарата "] as String?) ?? '',
        field3: (currentMap[" Международное непатентованное наименование"]
                as String?) ??
            '',
        field4: (currentMap["Фармакотерапевтическая группа"] as String?) ?? '',
        field5: (currentMap[
                    "Состав, описание, форма выпуска (лекарственная форма, действующее вещество)"]
                as String?) ??
            '',
        field6: (currentMap["Показания к применению "] as String?) ?? '',
        field7: (currentMap[" Противопоказания"] as String?) ?? '',
        field8: (currentMap[
                    "Применение при беременности, в период грудного вскармливания, влияние на фертильность, рекомендации для пациентов детородного возраста "]
                as String?) ??
            '',
        field9: (currentMap[
                    "Особые группы пациентов (педиатрические, гериатрические, с сопутствующей патологией )"]
                as String?) ??
            '',
        field10: (currentMap["Способы применения и дозы (способ введения)"]
                as String?) ??
            '',
        field11: (currentMap["Побочные действия"] as String?) ?? '',
        field12: (currentMap["Передозировка (симптомы и методы лечения)"]
                as String?) ??
            '',
        field13: (currentMap[
                    "Взаимодействие с другими лекарственными веществами, коррекция дозы"]
                as String?) ??
            '',
        field14: (currentMap[" Особые указания"] as String?) ?? '',
        field15: (currentMap["Предупреждения "] as String?) ?? '',
        field16: (currentMap[
                    "Влияние на способность управлять транспортными средствами"]
                as String?) ??
            '',
        field17: (currentMap["Условия хранения"] as String?) ?? '',
        field18: (currentMap["Срок годности "].toString() as String?) ?? '',
        itemId: i,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      final Map<String, Field> fields = {
        'tm': fieldTm,
        'ru': fieldRu,
      };
      final Drug drug = Drug(
        id: i,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        fields: fields,
      );
      drugs.add(drug);
    }
    print(drugs.length);

    final generatedFile = File('assets/json/generated.json');
    if (generatedFile.existsSync()) {
      await generatedFile.delete();
    }
    await generatedFile.create(recursive: true);

    final newContent = drugs.map((e) => e.toModel().toJson()).toList();
    log(newContent.toString());
    await generatedFile.writeAsString(jsonEncode(newContent));
  } catch (e) {
    print(e);
  }
}
