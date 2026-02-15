 import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:memory_game/resources/strings/tags.dart';
import 'package:memory_game/services/logging.dart';
import 'package:memory_game/services/messaging/registery.dart';
import 'package:memory_game/app/features/navigation/router.dart';
import 'shell.dart';


void main() async {
  runZonedGuarded<void>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    AppNavigator.init();
    MessageRegistery.init();

    runApp(const AppShell());
  }, (err, st) {
    AppLogger.fatal(err.toString(), LogTags.main, err, st);
  });
}
