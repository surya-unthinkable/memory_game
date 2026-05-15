import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/utils/models.dart';
import 'user.dart';

part 'player.g.dart';


/// Player information interface.
abstract interface class PlayerView implements AbstractUserModel {

  /// Color of the player.
  PlayerType get playerType;

  /// Remote user address info.
  SocketEndpoint? get endpoint;
}

/// Lobby player information.
abstract interface class LobbyPlayerView implements PlayerView {

  /// Is player ready for match.
  bool get isReady;
}

/// Match player information
abstract interface class MatchPlayerView implements PlayerView {

  /// Is the player is in true color.
  bool get trueColor;

  /// Player score.
  int get score;
}


/// Readonly [LobbyPlayerView] for client.
@JsonSerializable()
class LobbyPlayerViewModel implements LobbyPlayerView {

  @override
  final String name;

  @override
  final String? avatar;

  @override
  final PlayerType playerType;

  @override
  final bool isReady;

  @override
  SocketEndpoint? get endpoint => null;

  bool get isRemote => endpoint != null;

  LobbyPlayerViewModel({
    required this.name,
    this.avatar,
    required this.playerType,
    required this.isReady,
  });

  factory LobbyPlayerViewModel.fromLobbyPlayer(LobbyPlayerModel model) {
    return LobbyPlayerViewModel(
      name: model.name,
      avatar: model.avatar,
      playerType: model.playerType,
      isReady: model.isReady,
    );
  }

  factory LobbyPlayerViewModel.fromJson(Map<String, dynamic> json) {
    return _$LobbyPlayerViewModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$LobbyPlayerViewModelToJson(this);
  }
}


/// Mutable [LobbyPlayerModel] for server.
class LobbyPlayerModel implements LobbyPlayerView {

  @override
  final String name;

  @override
  final String? avatar;

  @override
  final PlayerType playerType;

  @override
  bool isReady = false;

  @override
  SocketEndpoint? endpoint;

  bool get isRemote => endpoint != null;

  LobbyPlayerModel({
    required this.name,
    this.avatar,
    this.endpoint,
    required this.playerType,
  });

  factory LobbyPlayerModel.fromMatchPlayer(MatchPlayerModel model) {
    return LobbyPlayerModel(
      name: model.name,
      avatar: model.avatar,
      playerType: model.playerType,
      endpoint: model.endpoint,
    );
  }

  @override
  String toString() {
    return 'LobbyPlayer($name)';
  }
}


/// Readonly [MatchPlayerView] for clients.
@JsonSerializable()
class MatchPlayerViewModel implements MatchPlayerView {

  @override
  final String name;

  @override
  final String? avatar;

  @override
  final PlayerType playerType;

  @override
  final bool trueColor;

  @override
  final int score;

  @override
  SocketEndpoint? get endpoint => null;

  bool get isRemote => endpoint != null;

  MatchPlayerViewModel({
    required this.name,
    this.avatar,
    required this.playerType,
    required this.trueColor,
    required this.score,
  });

  factory MatchPlayerViewModel.fromMatchPlayer(MatchPlayerModel model) {
    return MatchPlayerViewModel(
      name: model.name,
      avatar: model.avatar,
      playerType: model.playerType,
      trueColor: model.trueColor,
      score: model.score,
    );
  }

  factory MatchPlayerViewModel.fromJson(Map<String, dynamic> json) {
    return _$MatchPlayerViewModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$MatchPlayerViewModelToJson(this);
  }
}

/// Mutable [LobbyPlayerModel] for server.
class MatchPlayerModel implements MatchPlayerView {

  @override
  final String name;

  @override
  final String? avatar;

  @override
  final PlayerType playerType;

  @override
  int score = 0;

  @override
  SocketEndpoint? endpoint;

  @override
  bool get trueColor => endpoint == null;

  MatchPlayerModel({
    required this.name,
    this.avatar,
    required this.playerType,
    this.endpoint,
  });

  factory MatchPlayerModel.fromLobbyPlayer(LobbyPlayerModel model) {
    return MatchPlayerModel(
      name: model.name,
      avatar: model.avatar,
      playerType: model.playerType,
      endpoint: model.endpoint,
    );
  }

  @override
  String toString() {
    return 'MatchPlayer($name, score: $score)';
  }
}
