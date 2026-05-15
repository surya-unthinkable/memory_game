part of 'bloc.dart';


abstract class LobbyEvent {}


/// [NetworkMessage] response received from server
final class OnReceiveMessageEvent extends LobbyEvent {
  final NetworkMessage message;

  OnReceiveMessageEvent(this.message);
}


/// [NetworkMessage] response received from server
final class OnReceiveServerEvent extends LobbyEvent {
  final ServerEvent event;

  OnReceiveServerEvent(this.event);
}


final class OnCreateLobbyEvent extends LobbyEvent {
  final MatchMode mode;
  final LobbyPlayerModel? host;

  OnCreateLobbyEvent(this.mode, [this.host]);
}

/// Initiating search lobbies
final class OnSearchLobbiesEvent extends LobbyEvent {}

/// Discover lobby message received from network
final class OnLobbyFoundEvent extends LobbyEvent {
  final LobbyInfo info;

  OnLobbyFoundEvent({
    required this.info,
  });
}

/// Joining specific lobby request to that server
final class OnJoinLobbyEvent extends LobbyEvent {
  final LobbyInfo info;

  OnJoinLobbyEvent({
    required this.info,
  });
}

/// Join lobby response from server
final class OnJoinLobbyReplyEvent extends LobbyEvent {
  final LobbyInfo info;

  OnJoinLobbyReplyEvent({
    required this.info,
  });
}

/// Leave lobby req to server or response from server
final class OnLeaveLobbyEvent extends LobbyEvent {
  final ExitReason? reason;

  OnLeaveLobbyEvent({
    this.reason,
  });
}
