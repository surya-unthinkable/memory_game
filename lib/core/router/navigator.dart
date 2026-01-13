import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memory_game/features/home/screen.dart';
import 'package:memory_game/features/match/screen.dart';
import 'package:memory_game/features/match/constants/enums.dart';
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
        path: RoutePaths.home,
        name: RoutePaths.home,
        pageBuilder: (context, state) {
          return MaterialPage(child: const HomeScreen());
        },
      ),
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.match,
        name: RoutePaths.match,
        pageBuilder: (context, state) {
          final extra = state.extra == null ? {} : state.extra as Map<String, dynamic>;
          final mode = extra['mode'] == null ? MatchMode.normal : extra['mode'] as MatchMode;
          final turn = extra['turn'] == null ? PlayerType.blue : extra['turn'] as PlayerType;
          return MaterialPage(child: MatchScreen(mode: mode, turn: turn));
        },
      ),
    ];

    router = GoRouter(
      navigatorKey: parentNavigatorKey,
      initialLocation: RoutePaths.home,
      routes: routes,
    );
  }
}
