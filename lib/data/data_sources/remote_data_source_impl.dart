import 'package:helper_app/domain/data_sources/i_remote_data_source.dart';
import 'package:helper_app/services/remote_api.dart';
import 'package:injectable/injectable.dart';
import 'package:models/models.dart';

@Injectable(as: IRemoteDataSource)
class RemoteDataSourceImpl implements IRemoteDataSource {
  const RemoteDataSourceImpl(this._remoteApi);

  final RemoteApi _remoteApi;

  @override
  Future<List<DrugModel>> getDrugs() => _remoteApi.getDrugs();
}
