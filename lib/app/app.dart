import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_app/app/di/injector.dart';
import 'package:helper_app/app/navigation/app_router.dart';
import 'package:helper_app/presentation/cubits/drug/drug_cubit.dart';
import 'package:helper_app/presentation/cubits/language/language_cubit.dart';
import 'package:helper_app/presentation/cubits/splash/splash_cubit.dart';
import 'package:internationalization/internationalization.dart';

class App extends StatefulWidget {
  const App({
    required this.androidSdkVersion,
    super.key,
  });
  final int androidSdkVersion;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _appRouter = AppRouter();
  final _languageCubit = i<LanguageCubit>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => i<DrugCubit>(),
        ),
        BlocProvider(
          create: (context) => i<SplashCubit>(),
        ),
        BlocProvider(
          create: (context) => _languageCubit,
        ),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        bloc: _languageCubit,
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            routerConfig: _appRouter.config(
              // includePrefixMatches: false, initialDeepLink: '/'
              deepLinkBuilder: (deepLink) {
                // ignore: prefer_const_constructors
                return DeepLink.path('/');
              },
            ),
            locale: state.maybeWhen(
              orElse: () => const Locale('ru'),
              succeeded: (locale) => locale,
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          );
        },
      ),
    );
  }
}
