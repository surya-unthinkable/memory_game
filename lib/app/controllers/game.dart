import 'dart:async' show FutureOr, StreamController;

import 'package:memory_game/app/models/match.dart';
import 'package:memory_game/resources/values/enums.dart';


/// [MatchConfig] stores the configuration for the [GameController]
class MatchConfig {
  final Duration hideDelay;
  final Duration matchedDelay;
  final Duration switchTurnDelay;
  final Duration gameoverDelay;

  MatchConfig({
    required this.hideDelay,
    required this.matchedDelay,
    required this.switchTurnDelay,
    required this.gameoverDelay,
  });

  factory MatchConfig.auto() {
    return MatchConfig(
      hideDelay: const Duration(milliseconds: 800),
      matchedDelay: const Duration(milliseconds: 800),
      switchTurnDelay: const Duration(milliseconds: 200),
      gameoverDelay: const Duration(milliseconds: 1200),
    );
  }
}


/// [GameController] handles the match logic and state updation throught [Stream].
class GameController {

  /// Complete state of the match.
  final MatchModel _state;

  /// Readonly state.
  MatchView get state => _state;

  /// Match configurations.
  final MatchConfig config;

  /// Controlls the mutation.
  bool mutate = true;

  /// Controller for the [Stream] of [MatchViewModel] players.
  late final StreamController<MatchViewModel> _snapshotController;

  /// A listenable stream of [MatchViewModel].
  Stream<MatchViewModel> get snapshotStream => _snapshotController.stream;

  GameController(
    this._state, [
    MatchConfig? config,
  ]): config = config ?? MatchConfig.auto(),
      _snapshotController = StreamController<MatchViewModel>.broadcast();

  FutureOr<void> reveal(int index) async {
    if (_state.gameover) return;

    // Safe exit
    final alreadyVisible = state.visible.contains(index);
    final alreadyMatched = state.matched.contains(state.positions[index]);
    if (!mutate || alreadyVisible || alreadyMatched) return;

    mutate = false;

    // Revel tapped card
    if (state.visible.length < 2) {
      _state.visible.clear();
      _state.visible.addAll([...state.visible, index]);
      _emit();
    }

    // No more turn left for current player
    if (state.visible.length == 2) {
      final visible = state.visible.toList();
      final cardMatched = state.positions[visible[0]] == state.positions[visible[1]];

      // checking for card match
      if (cardMatched) {
        final cardIndex = state.positions[state.visible.first];
        await Future.delayed(config.matchedDelay);
        _state.players.where((p) => _state.turnOf == p.playerType).first.score += 1;
        _state.matched.add(cardIndex);
        _state.visible.clear();
        _emit();
      } else {
        await Future.delayed(config.hideDelay);
        _state.visible.clear();
        _emit();
      }

      // checking for gamer over else switch turn
      if (_state.gameover) {
        await Future.delayed(config.gameoverDelay);
        _state.gameover = true;
        _state.winner = _state.blue.score > _state.red.score
            ? PlayerType.blue
            : _state.red.score > _state.blue.score
              ? PlayerType.red
              : null;
        _emit();
      } else if (!cardMatched) {
        await Future.delayed(config.switchTurnDelay);
        _state.turnOf = _state.turnOf.other;
        _emit();
      }
    }

    mutate = true;
  }

  MatchViewModel get snapshot => MatchViewModel.fromModel(_state);

  /// Emits the updated state snapshot into stream.
  void _emit() {
    _snapshotController.add(snapshot);
  }

  void dispose() {
    _snapshotController.close();
  }
}
