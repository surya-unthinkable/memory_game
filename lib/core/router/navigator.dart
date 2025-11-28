import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:memory_game/features/lobby/screen.dart';
import 'package:memory_game/features/match/constants/enums.dart';
import 'package:memory_game/features/match/screen.dart';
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

  AppNavigator._internal() {
    final routes = <RouteBase>[
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.lobby,
        name: RoutePaths.lobby,
        pageBuilder: (context, state) {
          return MaterialPage(child: const LobbyScreen());
        },
      ),
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.match,
        name: RoutePaths.match,
        pageBuilder: (context, state) {
          final mode = state.extra is MatchMode ? state.extra as MatchMode : MatchMode.normal;
          return MaterialPage(child: MatchScreen(mode: mode));
        },
      ),
    ];

    router = GoRouter(
      navigatorKey: parentNavigatorKey,
      initialLocation: RoutePaths.lobby,
      routes: routes,
    );
  }
}
