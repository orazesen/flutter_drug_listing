import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import 'package:models/models.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

const String _tag = 'LocalDatabase';

@singleton
class LocalDatabase {
  Database? _database;
  final String _drugsTable = 'drugs';
  bool isReady = false;

  LocalDatabase() {
    _openDatabase();
  }

  Future<void> _openDatabase() async {
    log('open database', name: _tag);
    try {
      final pathToDb = await getPath();

      final exits = await isExist(pathToDb);
      if (exits) {
        // open the database
        _database = await openDatabase(
          pathToDb,
          version: 1,
        );
      } else {
        // open the database
        _database = await openDatabase(
          pathToDb,
          version: 1,
          onCreate: (db, version) async {
            final batch = db.batch();
            batch.execute('''
create table $_drugsTable ( 
id integer, 
createdAt text,
updatedAt text,
fields text)
''');
            await batch.commit();
          },
        );
        await _fillTable();
      }
      isReady = true;
    } catch (e) {
      log('Opening error: ', error: e, name: _tag);
    }
    log('Database set up finished');
  }

  Future<String> getPath() async {
    final databasesPath = await getDatabasesPath();
    final db = join(databasesPath, 'database.db');
    return db;
  }

  Future<bool> isExist(String path) => File(path).exists();

  Future<void> _fillTable() async {
    final jsonList = await loadJsonFromAssets('assets/json/data.json');
    final models = jsonList
        .map((e) => DrugModel.fromJson(e as Map<String, Object?>))
        .toList();
    await setDrugs(models);
  }

  Future<List> loadJsonFromAssets(String filePath) async {
    String jsonString = await rootBundle.loadString(filePath);
    return jsonDecode(jsonString);
  }

  Future<bool> setDrugs(List<DrugModel> drugs) async {
    try {
      await _database?.rawDelete('delete from $_drugsTable');
      final batch = _database?.batch();
      for (var drug in drugs) {
        if (drug.fields == null || (drug.fields?.isEmpty ?? true)) {
          continue;
        }
        batch?.insert(_drugsTable, {
          'id': drug.id,
          'createdAt': drug.createdAt?.toIso8601String() ?? '',
          'updatedAt': drug.updatedAt?.toIso8601String() ?? '',
          'fields': jsonEncode(drug.fields?.map((e) => e?.toJson()).toList()),
        });
      }
      await batch?.commit(noResult: true);
      return true;
    } catch (e) {
      log('Setting drugs failed!', name: _tag);
      rethrow;
    }
  }

  Future<List<DrugModel>> getDrugs() async {
    try {
      final sqlDrugs = await _database?.query(_drugsTable);
      final List<DrugModel> drugs = [];
      if (sqlDrugs != null && sqlDrugs.isNotEmpty) {
        for (var drug in sqlDrugs) {
          final id = drug['id'] as int;
          final createdAt = DateTime.tryParse(drug['createdAt'] as String);
          final updatedAt = DateTime.tryParse(drug['updatedAt'] as String);
          final json = drug['fields'] as String;
          final fieldsList = jsonDecode(json) as List;
          final fields = fieldsList
              .map(
                (e) => DrugFieldModel.fromJson(e as Map<String, Object?>),
              )
              .toList();

          drugs.add(
            DrugModel(
              id: id,
              createdAt: createdAt,
              updatedAt: updatedAt,
              fields: fields,
            ),
          );
        }
      }
      return drugs;
    } catch (e) {
      log('Getting locations failed!', name: _tag);
      rethrow;
    }
  }

  bool get isDatabaseReady => isReady;
}
