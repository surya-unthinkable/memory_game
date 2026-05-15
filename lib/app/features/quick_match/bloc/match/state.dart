part of 'bloc.dart';


class QuickMatchState {
  final MatchViewModel? state;

  const QuickMatchState({
    this.state,
  });

  factory QuickMatchState.initial() {
    return const QuickMatchState();
  }

  factory QuickMatchState.ready({
    required MatchViewModel state,
  }) {
    return QuickMatchState(
      state: state,
    );
  }

  QuickMatchState copyWith({
    MatchViewModel? state,
  }) {
    return QuickMatchState(
      state: state ?? this.state,
    );
  }
}
