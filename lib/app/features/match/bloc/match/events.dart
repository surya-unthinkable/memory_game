part of 'bloc.dart';

abstract class GameMatchEvent {}

class OnRevealCardEvent extends GameMatchEvent {
  final int index;

  OnRevealCardEvent(this.index);
}

class OnUpdateStateEvent extends GameMatchEvent {
  final MatchState state;
  final PlayerState blue;
  final PlayerState red;
  final bool listenInput;

  OnUpdateStateEvent({
    required this.state,
    required this.blue,
    required this.red,
    required this.listenInput,
  });
}

class OnLeaveLobbyEvent extends GameMatchEvent {}

class OnExitMatchEvent extends GameMatchEvent {}
