import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/services/connectivity/sockets/tcp_server.dart';
import 'package:memory_game/utils/models.dart';
import 'card.dart';
import 'player.dart';

part 'match.g.dart';


/// Readonly inferface of match for clients.
abstract interface class MatchView {

  /// Unique identifier for the match.
  String get code;

  /// Difficulaty mode.
  MatchMode get mode;

  /// Unique cards in the match.
  List<CardView> get cards;

  /// Order of cards in the view. Each item represents index of card in cards.
  List<int> get positions;

  /// Positions where card face is visible.
  Set<int> get visible;

  /// Positions where card is matched.
  Set<int> get matched;

  /// Player having the turn.
  PlayerType get turnOf;

  /// Gameover status.
  bool get gameover;

  /// Winner of the match.
  PlayerType? get winner;

  /// Blue player
  MatchPlayerView get blue;

  /// Red player
  MatchPlayerView get red;

  /// Dedicated TCP server for match
  SocketEndpoint get endpoint;
}


/// Match snapshot
@JsonSerializable()
class MatchViewModel implements MatchView {

  @override
  final String code;

  @override
  final MatchMode mode;

  @override
  final List<CardViewModel> cards;

  @override
  final List<int> positions;

  @override
  final Set<int> visible;

  @override
  final Set<int> matched;

  @override
  final PlayerType turnOf;

  @override
  final bool gameover;

  @override
  final PlayerType? winner;

  @override
  final MatchPlayerViewModel blue;

  @override
  final MatchPlayerViewModel red;

  @override
  final SocketEndpoint endpoint;

  MatchViewModel({
    required this.code,
    required this.mode,
    required this.cards,
    required this.positions,
    required this.visible,
    required this.matched,
    required this.blue,
    required this.red,
    required this.turnOf,
    required this.gameover,
    required this.winner,
    required this.endpoint,
  });

  factory MatchViewModel.fromModel(MatchModel model) {
    return MatchViewModel(
      code: model.code,
      mode: model.mode,
      cards: List.unmodifiable(model.cards),
      positions: List.unmodifiable(model.positions),
      visible: Set.unmodifiable(model.visible),
      matched: Set.unmodifiable(model.matched),
      blue: MatchPlayerViewModel.fromMatchPlayer(model.blue),
      red: MatchPlayerViewModel.fromMatchPlayer(model.red),
      turnOf: model.turnOf,
      gameover: model.gameover,
      winner: model.winner,
      endpoint: model.endpoint,
    );
  }

  factory MatchViewModel.fromJson(Map<String, dynamic> json) {
    return _$MatchViewModelFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$MatchViewModelToJson(this);
  }
}


/// Match state information on server side.
class MatchModel implements MatchView {

  @override
  final String code;

  @override
  final MatchMode mode;

  @override
  final List<CardModel> cards;

  @override
  final List<int> positions;

  @override
  final Set<int> visible;

  @override
  final Set<int> matched;

  @override
  PlayerType turnOf;

  @override
  bool gameover;

  @override
  PlayerType? winner;

  final Set<MatchPlayerModel> players;

  @override
  MatchPlayerModel get blue => players.where((p) => p.playerType == PlayerType.blue).first;

  @override
  MatchPlayerModel get red => players.where((p) => p.playerType == PlayerType.red).first;

  /// Dedicated TCP server for the lobby.
  final TCPServer socket;

  @override
  SocketEndpoint get endpoint => socket.endpoint!;

  MatchModel({
    required this.code,
    required this.mode,
    required this.cards,
    required this.positions,
    required this.players,
    required this.socket,
    PlayerType? initialTurn,
  }): visible = {},
      matched = {},
      turnOf = initialTurn ?? PlayerType.blue,
      gameover = false,
      winner = null,
      assert(cards.length == mode.count),
      assert(cards.length*2 == positions.length),
      assert(players.map((p) => p.playerType).toSet().length == 2);

  factory MatchModel.random({
    required String key,
    required MatchMode mode,
    required List<MatchPlayerModel> players,
    required TCPServer socket,
    PlayerType? initialTurn,
    bool isLocal = false,
  }) {
    final length = mode.count;
    final positions = List.generate(length*2, (i) => i%length);
    positions.shuffle();

    Set<CardModel> cards = {};
    while (cards.length < length) {
      cards.add(CardModel.random());
    }
    return MatchModel(
      code: isLocal ? '' : key,
      mode: mode,
      cards: List.unmodifiable(cards),
      positions: List.unmodifiable(positions),
      players: Set.unmodifiable(players),
      socket: socket,
      initialTurn: initialTurn,
    );
  }

  factory MatchModel.fromLobbyWithRandom(LobbyModel model) {
    return MatchModel.random(
      key: model.code,
      mode: model.mode,
      players: model.players.map(MatchPlayerModel.fromLobbyPlayer).toList(),
      socket: model.socket,
    );
  }
}
