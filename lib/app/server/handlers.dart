import 'dart:async';

import 'package:memory_game/app/messaging/index.dart';
import 'package:memory_game/app/messaging/types/index.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/services/connectivity/sockets/udp_socket.dart';
import 'events.dart';
import 'lobby_manager.dart';
import 'match_manager.dart';
import 'service.dart';


/// Handler indentifier
enum HandlerType {
  server,
  lobby,
  match,
}


extension MessagegTypeHandler on MessageType {

  /// Helper extension method to indentify [HandlerType] based on [MessageType].
  HandlerType handlerType() {
    if ([
      MessageType.matchOver,
      MessageType.playMove
    ].contains(this)) {
      return HandlerType.match;
    }

    if ([
      MessageType.searchLobby,
      MessageType.joinLobby,
      MessageType.playerIntro,
      MessageType.readyStatus,
      MessageType.matchStarted
    ].contains(this)) {
      return HandlerType.lobby;
    }

    return HandlerType.server;
  }
}


/// Abstract base class for implementing handler.
abstract interface class MessageHandler {
  FutureOr<ServerEvent?> handle(NetworkMessage m);
}


/// Handles all the messsages that aren't handled by other handlers.
class ServerHandler implements MessageHandler {
  final ServerService server;

  ServerHandler(this.server);

  @override
  FutureOr<ServerEvent?> handle(NetworkMessage m) {
    return (switch (m.message) {
      _ => null,
    });
  }
}

/// Handles lobby specific messages.
class LobbyHandler implements MessageHandler {
  final LobbyManager manager;

  LobbyHandler(this.manager);

  @override
  FutureOr<ServerEvent?> handle(NetworkMessage m) {
    return (switch (m.message) {
      SearchLobbyMessage _ => _handleSearchLobby(m as NetworkMessage<SearchLobbyMessage>),
      JoinLobbyAckMessage _ => _handleJoinLobby(m as NetworkMessage<JoinLobbyAckMessage>),
      _ => null,
    });
  }

  UDPSocket get serverSocket => manager.server.transport.socket;
  LobbyModel? get lobbyModel => manager.server.lobbyManager.lobby;

  FutureOr<ServerEvent?> _handleSearchLobby(NetworkMessage<SearchLobbyMessage> m) {
    final socket = serverSocket;
    assert(socket.isRunning);

    final lobby = lobbyModel;
    if (lobby == null) return null;

    final message = LobbyInfoMessage(
      name: manager.server.userData.name,
      address: socket.address!.address,
      port: socket.port!,
      capacity: lobby.maxPlayers,
      available: lobby.maxPlayers - lobby.players.length,
    );

    final nm = NetworkMessage(socket.endpoint!, message);
    manager.server.transport.socket.channel!.addOutgoing(nm.toDatagram());
    return null;
  }

  FutureOr<ServerEvent?> _handleJoinLobby(NetworkMessage<JoinLobbyAckMessage> m) {
    final lobby = lobbyModel;
    if (lobby == null) return null;

    final socket = manager.server.transport.socket;
    assert(socket.isRunning);

    final available = lobby.maxPlayers - lobby.players.length;
    final message = JoinLobbyAckMessage(
      name: manager.server.userData.name,
      address: available > 0 ? socket.address!.address : '',
      port: available > 0 ? socket.port! : 0,
      capacity: lobby.maxPlayers,
      available: available,
    );

    final nm = NetworkMessage(socket.endpoint!, message);
    manager.server.transport.socket.channel!.addOutgoing(nm.toDatagram());
    return null;
  }
}

/// Handles match specific messages.
class MatchHandler implements MessageHandler {
  final MatchManager manager;

  MatchHandler(this.manager);

  @override
  FutureOr<ServerEvent?> handle(NetworkMessage m) {
    return null;
  }
}
