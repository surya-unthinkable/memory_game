part of 'bloc.dart';

abstract class GameEvent {}

class PlayMoveEvent extends GameEvent {
  final int position;

  PlayMoveEvent(this.position);
}

class SwitchTurnEvent extends GameEvent {}

class GameOverEvent extends GameEvent {
  final PlayerType? winner;

  GameOverEvent(this.winner);
}
