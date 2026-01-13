part of 'bloc.dart';


class GameState {
  final MatchMode mode;
  final List<CardModel> cards;
  final List<int> positions;
  final List<int> visible;
  final PlayerType turn;
  final PlayerModel bluePlayer;
  final PlayerModel redPlayer;
  final bool gameover;
  final PlayerType? winner;
  final bool allowUserInput;

  GameState({
    required this.mode,
    required this.cards,
    required this.positions,
    required this.turn,
    required this.bluePlayer,
    required this.redPlayer,
    this.visible = const [],
    this.gameover = false,
    this.winner,
    this.allowUserInput = true,
  });

  factory GameState.initial({
    required MatchMode mode,
    required PlayerType turn,
  }) {
    final cards =  CardModel.generate(mode).toList();
    final positions = List.generate(cards.length*2, (i) => i%cards.length);
    positions.shuffle();

    return GameState(
      mode: mode,
      cards: cards,
      positions: positions,
      turn: turn,
      bluePlayer: PlayerModel.blue(),
      redPlayer: PlayerModel.red(),
    );
  }

  GameState switchTurn({
    required PlayerType turn,
  }) {
    return _copyWith(
      visible: [],
      turn: turn,
    );
  }

  GameState setVisible({
    required List<int>? visible,
  }) {
    return _copyWith(visible: visible ?? const []);
  }

  GameState setGameOver({
    required PlayerType? winner,
  }) {
    return _copyWith(
      visible: const [],
      gameover: true,
      winner: winner,
      allowUserInput: false,
    );
  }

  GameState enableUserInput() {
    return _copyWith(allowUserInput: true);
  }

  GameState disableUserInput() {
    return _copyWith(allowUserInput: false);
  }

  GameState _copyWith({
    List<int>? visible,
    PlayerType? turn,
    bool? gameover,
    PlayerType? winner,
    bool? allowUserInput,
  }) {
    return GameState(
      mode: mode,
      cards: cards,
      positions: positions,
      bluePlayer: bluePlayer,
      redPlayer: redPlayer,
      visible: visible ?? this.visible,
      turn: turn ?? this.turn,
      gameover: gameover ?? this.gameover,
      winner: winner ?? this.winner,
      allowUserInput: allowUserInput ?? this.allowUserInput,
    );
  }

  PlayerModel get turnOf => (switch (turn) {
    PlayerType.blue => bluePlayer,
    PlayerType.red => redPlayer,
  });
}
