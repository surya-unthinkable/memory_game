import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/shared/navigation/router.dart';
// import 'package:memory_game/app/repository/server.dart';


class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        // RepositoryProvider<NetworkRepo>(
        //   create: (ctx) => NetworkRepo(),
        //   dispose: (repo) => repo.close(),
        // ),
        // RepositoryProvider<ServerRepo>(
        //   create: (ctx) => ServerRepo(
        //     networkRepo: ctx.read<NetworkRepo>(),
        //   ),
        //   dispose: (repo) => repo.dispose(),
        // ),
      ],
      child: MaterialApp.router(
        themeAnimationStyle: AnimationStyle(
          curve: Curves.easeInOut,
          duration: const Duration(milliseconds: 600),
          reverseCurve: Curves.easeInOut,
          reverseDuration: const Duration(milliseconds: 600),
        ),
        theme: ThemeData(),
        debugShowCheckedModeBanner: false,
        routerConfig: AppNavigator.router,
      ),
    );
  }
}
