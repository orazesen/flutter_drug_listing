import 'package:models/models.dart';

abstract class IRemoteDataSource {
  Future<List<DrugModel>> getDrugs();
}
