import 'package:models/models.dart';

abstract class ILocalDataSource {
  Future<List<DrugModel>> getDrugs();
  Future<bool> setDrugs(List<DrugModel> drugs);
  bool checkDatabase();
  String getLocale();
  Future<bool> setLocale(String locale);
}
