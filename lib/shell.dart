import 'package:flutter/material.dart';
import 'package:memory_game/app/features/navigation/router.dart';


class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(),
      debugShowCheckedModeBanner: false,
      routerConfig: AppNavigator.router,
    );
  }
}
