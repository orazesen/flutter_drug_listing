import 'package:get_it/get_it.dart';
import 'package:helper_app/app/di/injector.config.dart';
import 'package:injectable/injectable.dart';

final GetIt i = GetIt.instance;

@injectableInit
void configureDependencies() => i.init();
