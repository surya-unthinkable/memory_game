import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memory_game/app/features/home/screen.dart';
import 'package:memory_game/app/features/match/screen.dart';
import 'package:memory_game/app/features/match/models/nav_data_model.dart';
import 'package:memory_game/app/features/match/widgets/wrapper.dart';
import 'route_paths.dart';


class AppNavigator {
  final GlobalKey<NavigatorState> parentNavigatorKey = GlobalKey<NavigatorState>();
  static late final GoRouter router;
  static final AppNavigator _instance = AppNavigator._internal();

  static AppNavigator get instance => _instance;
  BuildContext get context => router.routerDelegate.navigatorKey.currentContext!;
  GoRouterDelegate get routerDelegate => router.routerDelegate;
  GoRouteInformationParser get routeInformationParser => router.routeInformationParser;

  static void init() {
    AppNavigator._internal();
  }

  static void goto(String path, [Object? data]) {
    AppNavigator.router.go(path, extra: data);
  }

  AppNavigator._internal() {
    final routes = <RouteBase>[
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.home,
        name: RoutePaths.home,
        pageBuilder: (context, state) {
          return MaterialPage(child: const HomeScreen());
        },
      ),
      ShellRoute(
        parentNavigatorKey: parentNavigatorKey,
        builder: (context, state, widget) {
          assert(state.extra != null);
          return (switch (state.extra) {
            MatchNavDataModel d => MatchWrapperWidget(data: d, child: widget),
            _ =>  Container(),
          });
        },
        routes: [
          GoRoute(
            path: RoutePaths.match,
            name: RoutePaths.match,
            pageBuilder: (context, state) {
              return MaterialPage(
                child: MatchScreen(
                  data: state.extra as MatchNavDataModel,
                ),
              );
            },
          ),
        ],
      ),
    ];

    router = GoRouter(
      navigatorKey: parentNavigatorKey,
      initialLocation: RoutePaths.home,
      routes: routes,
    );
  }
}
