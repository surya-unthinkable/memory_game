 import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:memory_game/resources/strings/tags.dart';
import 'package:memory_game/services/logging.dart';
import 'package:memory_game/app/messaging/registery.dart';
import 'package:memory_game/app/shared/navigation/router.dart';
import 'shell.dart';
import 'di.dart';


void main() async {
  runZonedGuarded<void>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    AppNavigator.init();
    MessageRegistery.init();
    await Hive.initFlutter();
    await Di.init();

    runApp(const AppShell());
  }, (err, st) {
    AppLogger.f(err.toString(), LogTags.main, err, st);
  });
}
