import 'dart:async';
import 'dart:io';

import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'service.dart';


/// [ServerProxy] objects for host client as to prevent direct access of server instance.
class ServerProxy {
  final ServerService _server;

  ServerProxy(this._server);

  /// Turns on the server.
  Future<void> start(InternetAddress address, int port) async {
    await _server.start(address, port);
  }

  /// Create and join the lobby. If success [LobbyView] is returned.
  Future<LobbyView?> createLobby(MatchMode mode, LobbyPlayerModel? player) {
    return _server.lobbyManager.create(mode, player);
  }

  /// Turns off the server.
  Future<void> stop() async {
    await _server.stop();
  }

  FutureOr<void> dispose() async {}
}
