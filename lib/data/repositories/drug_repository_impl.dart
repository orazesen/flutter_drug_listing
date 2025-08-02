import 'package:helper_app/domain/data_sources/i_local_data_source.dart';
import 'package:helper_app/domain/repositories/i_drug_repository.dart';
import 'package:helper_app/services/remote_database.dart';
import 'package:injectable/injectable.dart';
import 'package:models/models.dart';

@Injectable(as: IDrugRepository)
class DrugRepositoryImpl implements IDrugRepository {
  DrugRepositoryImpl(
    this._localDataSource,
  );
  final ILocalDataSource _localDataSource;
  final RemoteDatabase _remoteDatabase = RemoteDatabase();

  @override
  Future<List<Drug>> getDrugs({bool isSync = false}) async {
    try {
      List<DrugModel> drugsModel = [];
      if (isSync) {
        drugsModel = await _remoteDatabase.getDrugs();
        if (drugsModel.isNotEmpty) {
          await _localDataSource.setDrugs(drugsModel);
        }
      }
      if (drugsModel.isEmpty) {
        drugsModel = await _localDataSource.getDrugs();
      }
      return drugsModel.map((e) => Drug.fromModel(e)).toList();
    } catch (_) {
      rethrow;
    }
  }

  @override
  Future<bool> setDrugs({required List<Drug> drugs}) =>
      _localDataSource.setDrugs(drugs.map((e) => e.toModel()).toList());

  @override
  bool checkDatabase() => _localDataSource.checkDatabase();
}
