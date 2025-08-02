import 'package:helper_app/domain/data_sources/i_local_data_source.dart';
import 'package:helper_app/domain/repositories/i_language_repository.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ILanguageRepository)
class LanguageRepositoryImpl implements ILanguageRepository {
  const LanguageRepositoryImpl(this._localDataSource);
  final ILocalDataSource _localDataSource;

  @override
  String getLocale() => _localDataSource.getLocale();

  @override
  Future<bool> setLocale(String locale) => _localDataSource.setLocale(locale);
}
