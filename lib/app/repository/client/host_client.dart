import 'dart:io';

import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/app/repository/client/remote_client.dart';
import 'package:memory_game/app/server/proxy.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/resources/values/enums.dart';


/// [HostClientRepo] provides implementation for online/LAN based game for host
class HostClientRepo extends AbstractRemoteClientRepo {

  final ServerProxy _server;

  @override
  bool get isHost => true;

  HostClientRepo({
    required ServerProxy server,
  }): _server = server;

  @override
  Future<void> init() async {
    await _server.start(
      InternetAddress(AppConstants.udpMulticastAddress),
      AppConstants.udpMulticastPort,
    );
  }

  @override
  void discoverLobbies() {
    throw UnsupportedError(notSupprtedMessage);
  }

  @override
  Future<LobbyView?> createLobby(MatchMode mode, LobbyPlayerModel? player) async {
    return await _server.createLobby(mode, player);
  }

  @override
  void joinLobby(InternetAddress address, int port) {
    throw UnsupportedError(notSupprtedMessage);
  }

  @override
  Future<void> introduce(InternetAddress address, int port) async {
    throw UnsupportedError(notSupprtedMessage);
  }

  @override
  void reveal(int index) {}

  @override
  void dispose() async {
    await _server.dispose();
  }

  // TODO: convert server events to bloc events
}
