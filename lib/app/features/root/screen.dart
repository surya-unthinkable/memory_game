import 'package:flutter/material.dart';
import 'package:memory_game/app/shared/navigation/index.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/services/storage/hive_db.dart';


class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration(milliseconds: AppConstants.splashMillis), _navigate);
  }

  Future<void> _setup() async {
    await HiveDB.instance.init();
  }

  Future<void> _navigate() async {
    await _setup();
    final user = HiveDB.instance.getUserData();
    if (user == null) {
      return AppNavigator.goto(RoutePaths.onboarding);
    }
    AppNavigator.goto(RoutePaths.home);
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: CircularProgressIndicator(
              color: Colors.orange,
            )
          ),
        ),
      ),
    );
  }
}