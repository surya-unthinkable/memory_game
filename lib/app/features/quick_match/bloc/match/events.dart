part of 'bloc.dart';

abstract class QuickMatchEvent {}

class OnRevealCardEvent extends QuickMatchEvent {
  final int index;

  OnRevealCardEvent(this.index);
}

class OnUpdateStateEvent extends QuickMatchEvent {
  final MatchViewModel state;

  OnUpdateStateEvent(this.state);
}

class OnLeaveLobbyEvent extends QuickMatchEvent {}

class OnExitMatchEvent extends QuickMatchEvent {}
