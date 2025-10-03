import 'package:flutter/material.dart';

import 'package:memory_game/core/router/navigator.dart';
import 'package:memory_game/shared/uikit/registery.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();
  AppNavigator.init();
  runApp(const AppRegistery());
}
