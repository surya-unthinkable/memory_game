import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/models.dart';
import '../../constants/enums.dart';

part 'state.dart';
part 'events.dart';


/// [GameBloc] handles game logic in a match
class GameBloc extends Bloc<GameEvent, GameState> {

  GameBloc({
    required MatchMode mode,
    required PlayerType turn,
  })
    : super(GameState.initial(
      mode: mode,
      turn: turn,
    ))
  {
    on<PlayMoveEvent>(_playMove);
    on<SwitchTurnEvent>(_switchTurn);
    on<GameOverEvent>(_matchEnd);
  }

  FutureOr<void> _playMove(PlayMoveEvent event, Emitter<GameState> emit) async {
    emit(state.disableUserInput());
    if (!state.visible.contains(event.position) && state.visible.length < 2) {
      final visible = [...state.visible, event.position];
      emit(state.setVisible(visible: visible));

      if (state.visible.length == 2) {
        if (state.positions[visible[0]] == state.positions[visible[1]]) {
          await Future.delayed(const Duration(milliseconds: 1200));
          state.cards[state.positions[visible[0]]].isMatched = true;
          state.turnOf.score += 1;

          final (winner, gameover) = _isGameOver();
          if (gameover) {
            await Future.delayed(const Duration(milliseconds: 500));
            emit(state.setGameOver(winner: winner));
          } else {
            emit(state.setVisible(visible: null));
          }
        } else {
          await Future.delayed(const Duration(milliseconds: 800));
          add(SwitchTurnEvent());
        }
      }
    }
    emit(state.enableUserInput());
  }

  FutureOr<void> _switchTurn(SwitchTurnEvent event, Emitter<GameState> emit) async {
    emit(state.disableUserInput());
    final (winner, finished) = _isGameOver();
    if (finished) {
      add(GameOverEvent(winner));
    } else {
      await Future.delayed(const Duration(milliseconds: 800));
      emit(state.switchTurn(turn: (switch (state.turn) {
        PlayerType.blue => PlayerType.red,
        PlayerType.red => PlayerType.blue,
      })));
    }
    emit(state.enableUserInput());
  }

  FutureOr<void> _matchEnd(GameOverEvent event, Emitter<GameState> emit) {
    emit(state.setGameOver(winner: event.winner));
  }

  (PlayerType?, bool) _isGameOver() {
    final matchedCardsCount = state.cards.where((e) => e.isMatched).length;
    if (matchedCardsCount == state.cards.length) {
      final winner = state.bluePlayer.score > state.redPlayer.score
        ? PlayerType.blue
        : state.redPlayer.score > state.bluePlayer.score
          ? PlayerType.red
          : null;
      return (winner, true);
    }
    return (null, false);
  }
}
