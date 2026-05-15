import 'dart:async';
import 'dart:io';

import 'package:memory_game/app/models/user.dart';
import 'package:memory_game/services/storage/hive_db.dart';
import 'events.dart';
import 'handlers.dart';
import 'lobby_manager.dart';
import 'match_manager.dart';
import 'router.dart';
import 'transport.dart';


/// Manages connections, message routing, lobby and match management.
class ServerService {
  final TransportService transport;
  final MessageRouter router;
  late final LobbyManager lobbyManager;
  late final MatchManager matchManager;

  final _eventController = StreamController<ServerEvent>.broadcast();

  Stream<ServerEvent> get events => _eventController.stream;

  UserDataModel get userData {
    final userData = HiveDB.instance.getUserData();
    assert(userData != null);
    return userData!;
  }

  ServerService(
    this.transport,
    this.router,
  ) {
    lobbyManager = LobbyManager(this);
    matchManager = MatchManager(this);
    _initHandlers();
  }

  bool get isRunning => transport.isRunning;

  Future<void> start(InternetAddress address, int port) async {
    await transport.start(address, port);
    router.start(transport.incoming, (e) => _eventController.add(e));
  }

  Future<void> stop() async {
    await transport.stop();
  }

  void _initHandlers() {
    router.handlers.clear();
    router.handlers.addAll({
      HandlerType.server: ServerHandler(this),
      HandlerType.lobby: LobbyHandler(lobbyManager),
      HandlerType.match: MatchHandler(matchManager),
    });
  }

  FutureOr<void> dispose() async {
    await transport.dispose();
    router.dispose();
  }
}
