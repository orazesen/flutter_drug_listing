import 'package:models/models.dart';

abstract class IDrugRepository {
  Future<List<Drug>> getDrugs({bool isSync = false});
  Future<bool> setDrugs({required List<Drug> drugs});
  bool checkDatabase();
}
