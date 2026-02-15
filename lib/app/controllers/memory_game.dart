import 'dart:async';

import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/app/features/match/models/player.dart';
import 'package:memory_game/app/features/match/models/match_state.dart';


/// [MatchSnapshot] consists of [MatchState] and [PlayerPlayer]'s data
typedef MatchSnapshot = (MatchState, PlayerState, PlayerState, bool);


/// [GameConfig] stores the configuration for the [GameController]
class GameConfig {
  final Duration hideDelay;
  final Duration matchedDelay;
  final Duration switchTurnDelay;
  final Duration gameoverDelay;

  GameConfig({
    required this.hideDelay,
    required this.matchedDelay,
    required this.switchTurnDelay,
    required this.gameoverDelay,
  });

  factory GameConfig.auto() {
    return GameConfig(
      hideDelay: const Duration(milliseconds: 800),
      matchedDelay: const Duration(milliseconds: 800),
      switchTurnDelay: const Duration(milliseconds: 200),
      gameoverDelay: const Duration(milliseconds: 1200),
    );
  }
}

/// [GameController] controlls the game state and exposes the relevant methods for state
/// mutation. Some methods can be async which can pause the mutation for few seconds for
/// state consistency.
class GameController {

  /// Provides immutable game state object
  MatchState state;

  /// Stores configuration
  GameConfig config;

  /// First player data
  late PlayerPlayer blue;

  /// Other player data
  late PlayerPlayer red;

  /// A flag to indicate the mutation is allowed to happen. This is used to prevent
  /// state corruption when there are async operations.
  late bool mutate;

  /// Controller for the [Stream] of [MatchSnapshot] for multiple listeners
  late final StreamController<MatchSnapshot> _snapshotController;

  GameController({
    required this.state,
    required this.config,
  }) {
    blue = PlayerPlayer.blue();
    red = PlayerPlayer.red();
    mutate = true;
    _snapshotController = StreamController<MatchSnapshot>.broadcast();
  }

  void dispose() async {
    await _snapshotController.close();
  }

  /// A listenable stream of snapshots
  Stream<MatchSnapshot> get snapshot => _snapshotController.stream;

  PlayerPlayer get turnOf => state.turn == PlayerType.red ? red : blue;

  /// Revels the card symbol on given index position
  void reveal(int index) async {

    // Safe exit
    final alreadyVisible = state.visible.contains(index);
    final alreadyMatched = state.cards[state.indicies[index]].isMatched;
    if (!mutate || alreadyVisible || alreadyMatched) return;

    mutate = false;

    // Revel tapped card
    if (state.visible.length < 2) {
      _emit(state.copyWith(visible: [...state.visible, index]));
    }

    // No more turn left for current player
    if (state.visible.length == 2) {
      final cardMatched = state.indicies[state.visible[0]] == state.indicies[state.visible[1]];

      // checking for card match
      if (cardMatched) {
        final cardIndex = state.indicies[state.visible.first];
        await Future.delayed(config.matchedDelay);
        turnOf.addScore();
        _emit(state.copyWith(
          cards: [
            ...state.cards.sublist(0, cardIndex),
            state.cards[cardIndex].copyWith(isMatched: true),
            ...state.cards.sublist(cardIndex+1),
          ],
          visible: [],
        ));
      } else {
        await Future.delayed(config.hideDelay);
        _emit(state.copyWith(visible: []));
      }

      // checking for gamer over else switch turn
      if (isGameover) {
        await Future.delayed(config.gameoverDelay);
        _emit(state.copyWith(
          gameover: true,
          winner: blue.score > red.score
            ? PlayerType.blue
            : red.score > blue.score
              ? PlayerType.red
              : null,
        ));
      } else if (!cardMatched) {
        await Future.delayed(config.switchTurnDelay);
        _emit(state.copyWith(turn: state.turn.other));
      }
    }

    mutate = true;
    _emit(state.copyWith());
  }

  bool get isGameover => state.cards.where((card) => !card.isMatched).isEmpty;

  /// Updates to new state and adds to stream as well
  void _emit(MatchState state) {
    assert(!_snapshotController.isClosed);
    this.state = state;
    _snapshotController.add((state, blue, red, mutate));
  }
}
