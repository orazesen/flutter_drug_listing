// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:helper_app/app/di/common_injectable_module.dart' as _i18;
import 'package:helper_app/data/data_sources/local_data_source_impl.dart'
    as _i10;
import 'package:helper_app/data/data_sources/remote_data_source_impl.dart'
    as _i8;
import 'package:helper_app/data/repositories/drug_repository_impl.dart' as _i12;
import 'package:helper_app/data/repositories/language_repository_impl.dart'
    as _i14;
import 'package:helper_app/domain/data_sources/i_local_data_source.dart' as _i9;
import 'package:helper_app/domain/data_sources/i_remote_data_source.dart'
    as _i7;
import 'package:helper_app/domain/repositories/i_drug_repository.dart' as _i11;
import 'package:helper_app/domain/repositories/i_language_repository.dart'
    as _i13;
import 'package:helper_app/presentation/cubits/drug/drug_cubit.dart' as _i17;
import 'package:helper_app/presentation/cubits/language/language_cubit.dart'
    as _i15;
import 'package:helper_app/presentation/cubits/splash/splash_cubit.dart'
    as _i16;
import 'package:helper_app/services/local_database.dart' as _i5;
import 'package:helper_app/services/remote_api.dart' as _i4;
import 'package:helper_app/services/remote_database.dart' as _i6;
import 'package:injectable/injectable.dart' as _i2;
import 'package:shared_preferences/shared_preferences.dart' as _i3;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i1.GetIt> init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final commonInjectableModule = _$CommonInjectableModule();
    await gh.factoryAsync<_i3.SharedPreferences>(
      () => commonInjectableModule.sharedPreferences,
      preResolve: true,
    );
    gh.singleton<_i4.RemoteApi>(() => _i4.RemoteApi());
    gh.singleton<_i5.LocalDatabase>(() => _i5.LocalDatabase());
    gh.singleton<_i6.RemoteDatabase>(() => _i6.RemoteDatabase());
    gh.factory<_i7.IRemoteDataSource>(
        () => _i8.RemoteDataSourceImpl(gh<_i4.RemoteApi>()));
    gh.factory<_i9.ILocalDataSource>(() => _i10.LocalDataSourceImpl(
          gh<_i5.LocalDatabase>(),
          gh<_i3.SharedPreferences>(),
        ));
    gh.factory<_i11.IDrugRepository>(
        () => _i12.DrugRepositoryImpl(gh<_i9.ILocalDataSource>()));
    gh.factory<_i13.ILanguageRepository>(
        () => _i14.LanguageRepositoryImpl(gh<_i9.ILocalDataSource>()));
    gh.factory<_i15.LanguageCubit>(
        () => _i15.LanguageCubit(gh<_i13.ILanguageRepository>()));
    gh.factory<_i16.SplashCubit>(
        () => _i16.SplashCubit(gh<_i11.IDrugRepository>()));
    gh.factory<_i17.DrugCubit>(
        () => _i17.DrugCubit(gh<_i11.IDrugRepository>()));
    return this;
  }
}

class _$CommonInjectableModule extends _i18.CommonInjectableModule {}
