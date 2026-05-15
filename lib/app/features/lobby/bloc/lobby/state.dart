part of 'bloc.dart';


abstract class LobbyState {
  final LobbyMode lobbyMode;

  LobbyState({
    required this.lobbyMode,
  });
}

final class LobbyLoadingState extends LobbyState {
  LobbyLoadingState({
    required super.lobbyMode,
  });
}

final class LobbyLoadingFailedState extends LobbyState {
  LobbyLoadingFailedState({
    required super.lobbyMode,
  });
}

final class LobbiesSearchState extends LobbyState {
  final Map<String, LobbyInfo> lobbies;
  final bool joining;

  LobbiesSearchState({
    required super.lobbyMode,
    this.lobbies = const {},
    this.joining = false,
  });

  LobbiesSearchState copyWith({
    Map<String, LobbyInfo>? lobbies,
    bool? joining,
  }) {
    return LobbiesSearchState(
      lobbyMode: lobbyMode,
      lobbies: lobbies ?? this.lobbies,
      joining: joining ?? this.joining,
    );
  }
}

final class LobbyJoinedState extends LobbyState {
  final LobbyView lobbyView;

  LobbyJoinedState({
    required super.lobbyMode,
    required this.lobbyView,
  });

  // LobbyJoinedState copyWith({
  // }) {
  //   return LobbyJoinedState(
  //     lobbyMode: lobbyMode,
  //     info: info,
  //   );
  // }
}

final class LobbyExitState extends LobbyState {
  final ExitReason? reason;

  LobbyExitState({
    required super.lobbyMode,
    this.reason,
  });
}
