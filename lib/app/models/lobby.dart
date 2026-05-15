import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/match.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/services/connectivity/sockets/tcp_server.dart';
import 'package:memory_game/utils/models.dart';
import 'player.dart';

part 'lobby.g.dart';


/// Lobby information provided to unknown client.
class LobbyInfo {

  /// Name of the lobby host.
  final String name;

  /// Maximum no. of player lobby allows.
  final int capacity;

  /// Space left in lobby.
  final int available;

  /// Lobby's server address.
  final String address;

  /// Lobby's server port.
  final int port;

  LobbyInfo({
    required this.name,
    required this.address,
    required this.port,
    required this.capacity,
    required this.available,
  });

  /// Tells wether player can join the lobby or not.
  bool get canJoin => (
    available != 0
    && capacity != 0
    && address.isNotEmpty
    && port != 0
  );
}


/// Basic lobby information interface.
abstract interface class LobbyView {
  String get code;
  int get maxPlayers;
  int get minPlayers;
  List<LobbyPlayerView> get players;
  MatchMode get mode;
  SocketEndpoint get endpoint;
}


/// Readonly [LobbyView] for clients.
@JsonSerializable()
class LobbyViewModel implements LobbyView {

  @override
  final String code;

  @override
  final int maxPlayers;

  @override
  final int minPlayers;

  @override
  final List<LobbyPlayerViewModel> players;

  @override
  final MatchMode mode;

  @override
  final SocketEndpoint endpoint;

  LobbyViewModel({
    required this.code,
    required this.maxPlayers,
    required this.minPlayers,
    required this.players,
    required this.mode,
    required this.endpoint,
  });

  factory LobbyViewModel.fromLobby(LobbyModel model) {
    return LobbyViewModel(
      code: model.code,
      maxPlayers: model.maxPlayers,
      minPlayers: model.minPlayers,
      players: model.players.map(LobbyPlayerViewModel.fromLobbyPlayer).toList(),
      mode: model.mode,
      endpoint: model.endpoint,
    );
  }

  factory LobbyViewModel.fromJson(Map<String, dynamic> json) {
    return _$LobbyViewModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$LobbyViewModelToJson(this);
  }
}


/// LMutable [LobbyModel] for server.
class LobbyModel implements LobbyView {

  @override
  final String code;

  @override
  final int maxPlayers = 2;

  @override
  final int minPlayers = 2;

  @override
  final List<LobbyPlayerModel> players;

  @override
  final MatchMode mode;

  /// Dedicated TCP server for the lobby.
  final TCPServer socket;

  /// Make sure socket is running before using it.
  @override
  SocketEndpoint get endpoint => socket.endpoint!;

  LobbyModel({
    required this.code,
    required this.mode,
    required this.socket,
    List<LobbyPlayerModel>? players,
  }): players = players ?? [];

  factory LobbyModel.fromMatch(MatchModel model) {
    return LobbyModel(
      code: model.code,
      mode: model.mode,
      players: model.players.map(LobbyPlayerModel.fromMatchPlayer).toList(),
      socket: model.socket,
    );
  }

  bool join(LobbyPlayerModel p) {
    if (players.length >= maxPlayers) return false;
    players.add(p);
    return true;
  }

  void remove(String name) {
    players.removeWhere((p) => p.name == name);
  }

  @override
  String toString() {
    return 'LobbyModel(players: [${players.join(', ')}])';
  }
}