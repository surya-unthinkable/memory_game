import 'package:flutter/material.dart';
import 'package:memory_game/core/router/navigator.dart';


class AppRegistery extends StatefulWidget {
  const AppRegistery({super.key});

  @override
  State<AppRegistery> createState() => _AppRegisteryState();
}

class _AppRegisteryState extends State<AppRegistery> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: ThemeData(),
      debugShowCheckedModeBanner: false,
      routerConfig: AppNavigator.router,
    );
  }
}
