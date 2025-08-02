// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auto_route/auto_route.dart' as _i4;
import 'package:flutter/material.dart' as _i5;
import 'package:helper_app/presentation/pages/drug_details/drug_details.dart'
    as _i1;
import 'package:helper_app/presentation/pages/home/home_page.dart' as _i2;
import 'package:helper_app/presentation/pages/splash/splash_page.dart' as _i3;
import 'package:models/models.dart' as _i6;

abstract class $AppRouter extends _i4.RootStackRouter {
  $AppRouter({super.navigatorKey});

  @override
  final Map<String, _i4.PageFactory> pagesMap = {
    DrugDetailsRoute.name: (routeData) {
      final args = routeData.argsAs<DrugDetailsRouteArgs>();
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: _i1.DrugDetailsPage(
          key: args.key,
          field: args.field,
        ),
      );
    },
    HomeRoute.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i2.HomePage(),
      );
    },
    SplashRoute.name: (routeData) {
      return _i4.AutoRoutePage<dynamic>(
        routeData: routeData,
        child: const _i3.SplashPage(),
      );
    },
  };
}

/// generated route for
/// [_i1.DrugDetailsPage]
class DrugDetailsRoute extends _i4.PageRouteInfo<DrugDetailsRouteArgs> {
  DrugDetailsRoute({
    _i5.Key? key,
    required _i6.Field field,
    List<_i4.PageRouteInfo>? children,
  }) : super(
          DrugDetailsRoute.name,
          args: DrugDetailsRouteArgs(
            key: key,
            field: field,
          ),
          initialChildren: children,
        );

  static const String name = 'DrugDetailsRoute';

  static const _i4.PageInfo<DrugDetailsRouteArgs> page =
      _i4.PageInfo<DrugDetailsRouteArgs>(name);
}

class DrugDetailsRouteArgs {
  const DrugDetailsRouteArgs({
    this.key,
    required this.field,
  });

  final _i5.Key? key;

  final _i6.Field field;

  @override
  String toString() {
    return 'DrugDetailsRouteArgs{key: $key, field: $field}';
  }
}

/// generated route for
/// [_i2.HomePage]
class HomeRoute extends _i4.PageRouteInfo<void> {
  const HomeRoute({List<_i4.PageRouteInfo>? children})
      : super(
          HomeRoute.name,
          initialChildren: children,
        );

  static const String name = 'HomeRoute';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}

/// generated route for
/// [_i3.SplashPage]
class SplashRoute extends _i4.PageRouteInfo<void> {
  const SplashRoute({List<_i4.PageRouteInfo>? children})
      : super(
          SplashRoute.name,
          initialChildren: children,
        );

  static const String name = 'SplashRoute';

  static const _i4.PageInfo<void> page = _i4.PageInfo<void>(name);
}
