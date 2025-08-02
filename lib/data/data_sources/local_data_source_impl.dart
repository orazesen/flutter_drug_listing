import 'package:helper_app/domain/data_sources/i_local_data_source.dart';
import 'package:helper_app/services/local_database.dart';
import 'package:injectable/injectable.dart';
import 'package:models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

@Injectable(as: ILocalDataSource)
class LocalDataSourceImpl implements ILocalDataSource {
  const LocalDataSourceImpl(this._localDatabase, this._preferences);

  final LocalDatabase _localDatabase;
  final SharedPreferences _preferences;

  @override
  Future<List<DrugModel>> getDrugs() => _localDatabase.getDrugs();

  @override
  Future<bool> setDrugs(List<DrugModel> drugs) =>
      _localDatabase.setDrugs(drugs);

  @override
  bool checkDatabase() => _localDatabase.isDatabaseReady;

  @override
  String getLocale() {
    return _preferences.getString('locale') ?? 'ru';
  }

  @override
  Future<bool> setLocale(String locale) async {
    return _preferences.setString('locale', locale);
  }
}
