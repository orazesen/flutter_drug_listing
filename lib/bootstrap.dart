import 'dart:async';
import 'dart:developer';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_app/app/di/injector.dart';
import 'package:intl/intl.dart';

const _tag = 'AppBlocObserver';
const _bootstrap = 'Bootstrap';

class AppBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)', name: _tag);
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)', name: _tag);
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(
  FutureOr<Widget> Function(int androidSdkVersion) builder,
) async {
  FlutterError.onError = (details) {
    log(details.exceptionAsString(), stackTrace: details.stack, name: _tag);
  };

  Bloc.observer = AppBlocObserver();

  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      configureDependencies();

      final locale = PlatformDispatcher.instance.locale;

      Intl.systemLocale = locale.toString();

      final deviceInfo = await DeviceInfoPlugin().deviceInfo;
      final androidSdkVersion =
          deviceInfo is AndroidDeviceInfo ? deviceInfo.version.sdkInt : 0;

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      runApp(await builder(androidSdkVersion));
    },
    (error, stackTrace) => log(
      'Error',
      error: error,
      name: _bootstrap,
    ),
  );
}
