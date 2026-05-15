import 'dart:io';

import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'abstract.dart';


abstract class AbstractRemoteClientRepo<E> extends AbstractClientRepo<E> {

  /// Subclasses may not need all methods to work. Use this message to throw
  /// [UnsupportedError].
  final notSupprtedMessage = 'Method not supported';

  /// An indication acknowledgin that server in on client side
  bool get isHost;

  /// Invoke essential async taskts
  Future<void> init();

  /// Lobby discovery (Peer Client)
  void discoverLobbies();

  /// Creating lobby (Host Client)
  Future<LobbyView?> createLobby(MatchMode mode, LobbyPlayerModel? player);

  /// Join a lobby (Peer Client)
  void joinLobby(InternetAddress address, int port);

  /// Provide client (player) introduction to server
  Future<void> introduce(InternetAddress address, int port);
}
