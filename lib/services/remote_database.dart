import 'package:injectable/injectable.dart';
import 'package:models/models.dart';
import 'package:postgres/postgres.dart';

///DB_HOST=216.250.12.144
///DB_PORT=5432
///DB_DATABASE=asset-helper
///DB_USERNAME=postgres
///DB_PASSWORD=a52024!

@singleton
class RemoteDatabase {
  Connection? _connection;
  bool isReady = false;
  final itemsTable = 'item';
  final itemFieldsTable = 'item_field';

  RemoteDatabase() {
    _openDatabase();
  }

  Future<void> _openDatabase() async {
    _connection = await Connection.open(Endpoint(
      host: '216.250.12.144',
      port: 5432,
      database: 'asset-helper',
      username: 'postgres',
      password: 'a52024!',
    ));

    isReady = true;
  }

  Future<List<DrugModel>> getDrugs() async {
    await Future.delayed(const Duration(seconds: 1), () {
      if (!isReady) {
        getDrugs();
        return;
      }
    });

    final items =
        await _connection?.execute(Sql.named('SELECT * FROM $itemsTable'));

    final itemFields = await _connection?.execute(
      Sql.named('SELECT * FROM $itemFieldsTable'),
    );

    List<DrugFieldModel> fields = [];

    if (itemFields != null && itemFields.isNotEmpty) {
      for (var field in itemFields) {
        DrugFieldModel newField = DrugFieldModel(
          id: field[0] as int?,
          locale: field[1] as String?,
          field1: field[2] as String?,
          field2: field[3] as String?,
          field3: field[4] as String?,
          field4: field[5] as String?,
          field5: field[6] as String?,
          field6: field[7] as String?,
          field7: field[8] as String?,
          field8: field[9] as String?,
          field9: field[10] as String?,
          field10: field[11] as String?,
          field11: field[12] as String?,
          field12: field[13] as String?,
          field13: field[14] as String?,
          field14: field[15] as String?,
          field15: field[16] as String?,
          field16: field[17] as String?,
          field17: field[18] as String?,
          itemId: field[19] as int?,
          createdAt: field[20] as DateTime?,
          updatedAt: field[21] as DateTime?,
          field18: field[22] as String?,
        );

        fields.add(newField);
      }
    }

    List<DrugModel> drugs = [];
    if (items != null && items.isNotEmpty) {
      for (var item in items) {
        DrugModel drug = DrugModel(
          id: item[0] as int?,
          createdAt: item[1] as DateTime?,
          updatedAt: item[2] as DateTime?,
        );
        final drugFields =
            fields.where((element) => element.itemId == drug.id).toList();

        drugs.add(drug.copyWith(
          fields: drugFields,
        ));
      }
    }

    return drugs;
  }
}
