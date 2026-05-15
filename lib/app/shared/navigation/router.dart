import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memory_game/app/shared/widgets/lobby_shell_widget.dart';
import 'package:memory_game/app/features/root/screen.dart';
import 'package:memory_game/app/features/onboarding/screen.dart';
import 'package:memory_game/app/features/home/screen.dart';
import 'package:memory_game/app/features/lobby_match/screen.dart';
import 'package:memory_game/app/features/quick_match/screen.dart';
import 'package:memory_game/app/features/lobby/screen.dart';
import 'package:memory_game/app/features/lobby/models/nav_data_model.dart';
import 'package:memory_game/app/features/quick_match/models/nav_data_model.dart';
import 'package:memory_game/resources/strings/tags.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/services/logging.dart';
import 'route_paths.dart';


class AppNavigator {
  static const _tag = LogTags.navigation;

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
    AppLogger.i("Goto '$path', ${data.runtimeType}", _tag);
    AppNavigator.router.go(path, extra: data);
  }

  AppNavigator._internal() {
    final routes = <RouteBase>[
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.root,
        name: RoutePaths.root,
        pageBuilder: (context, state) {
          return MaterialPage(child: const RootScreen());
        },
      ),
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.onboarding,
        name: RoutePaths.onboarding,
        pageBuilder: (context, state) {
          return MaterialPage(child: const OnboardingScreen());
        },
      ),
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
        builder: (ctx, state, child) {
          assert(state.extra != null);
          final data = state.extra as LobbyMatchNavDataModel;

          return LobbyShellWidget(
            isHost: data.lobbyMode == LobbyMode.create,
            child: child,
          );
        },
        routes: <RouteBase>[
          GoRoute(
            path: RoutePaths.lobby,
            name: RoutePaths.lobby,
            pageBuilder: (context, state) {
              assert(state.extra != null);
              return MaterialPage(
                child: LobbyScreen(
                  data: state.extra as LobbyMatchNavDataModel,
                )
              );
            },
          ),
          GoRoute(
            path: RoutePaths.lobbyMatch,
            name: RoutePaths.lobbyMatch,
            pageBuilder: (context, state) {
              assert(state.extra != null);
              return MaterialPage(
                child: LobbyMatchScreen(
                  // data: state.extra as LobbyMatchNavDataModel,
                )
              );
            },
          ),
        ],
      ),
      GoRoute(
        parentNavigatorKey: parentNavigatorKey,
        path: RoutePaths.quickMatch,
        name: RoutePaths.quickMatch,
        pageBuilder: (context, state) {
          return MaterialPage(
            child: QuickMatchScreen(
              data: state.extra as QuickMatchNavDataModel,
            ),
          );
        },
      ),
    ];

    router = GoRouter(
      navigatorKey: parentNavigatorKey,
      initialLocation: RoutePaths.root,
      routes: routes,
    );
  }
}
