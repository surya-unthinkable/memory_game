import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/app/features/match/models/card.dart';


/// [MatchState] stores the immutable state of memory game match
class MatchState {

  /// [MGMatchMode] states the no. of cards
  final MatchMode mode;

  /// Stores list of unique (symbol) cards
  final List<GameCard> cards;

  /// Stores the order of cards appearing such that each item is the index pointing to
  /// that card in cards.
  final List<int> indicies;

  /// An flag for gameover state
  final bool gameover;

  /// Winner of the game
  final PlayerType? winner;

  /// Stores the indicies of positiong where card is visible
  final List<int> visible;

  /// Tells the current turn
  final PlayerType turn;

  const MatchState({
    required this.mode,
    required this.cards,
    required this.indicies,
    this.gameover = false,
    this.winner,
    this.visible = const [],
    this.turn = PlayerType.blue,
  });

  /// Produces a random initial state
  factory MatchState.random(
    MatchMode mode, [
    PlayerType initialTurn = PlayerType.blue,
  ]) {
    final length = mode.count;
    final indicies = List.generate(length*2, (i) => i%length);
    indicies.shuffle();

    Set<GameCard> cards = {};
    while (cards.length < length) {
      cards.add(GameCard.random());
    }

    return MatchState(
      mode: mode,
      cards: cards.toList(growable: false),
      indicies: List.unmodifiable(indicies),
      visible: List.unmodifiable([]),
    );
  }

  MatchState copyWith({
    List<GameCard>? cards,
    bool? gameover,
    PlayerType? winner,
    List<int>? visible,
    PlayerType? turn,
  }) {
    return MatchState(
      mode: mode,
      cards: cards ?? this.cards,
      indicies: indicies,
      gameover: gameover ?? this.gameover,
      winner: winner ?? this.winner,
      visible: List.unmodifiable(visible ?? this.visible),
      turn: turn ?? this.turn,
    );
  }
}
