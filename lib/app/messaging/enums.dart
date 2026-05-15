
/// Types of messages sent over the network.
enum MessageType {

  /// Discovering hosts with lobby.
  searchLobby,

  /// Reply from hosted lobby with their information
  lobbyInfo,

  /// Attempt to join the lobby.
  joinLobby,

  /// Reply from lobby on attempt to join.
  joinLobbyAck,

  /// Player introduction to lobby.
  playerIntro,

  /// Lobby state.
  lobbyData,

  /// Player joined data.
  playerJoined,

  /// Player is ready for match
  readyStatus,

  /// Match has been started.
  matchStarted,

  /// Player plays the move.
  playMove,

  /// Match is finished.
  matchOver,

  /// Player has exited lobby.
  exitLobby;

  @override
  String toString() => "MessageType.$name";
}

