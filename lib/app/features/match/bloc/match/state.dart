part of 'bloc.dart';


class GameMatchState {
  final MatchState? state;
  final PlayerState? blue;
  final PlayerState? red;
  final bool listenInput;

  final bool loading;
  final Object? error;

  const GameMatchState({
    this.state,
    this.blue,
    this.red,
    this.listenInput = false,
    this.loading = false,
    this.error,
  });

  factory GameMatchState.initial() {
    return const GameMatchState(loading: true);
  }

  factory GameMatchState.ready({
    required MatchState state,
    required PlayerState blue,
    required PlayerState red,
  }) {
    return GameMatchState(
      state: state,
      blue: blue,
      red: red,
      loading: false,
    );
  }

  factory GameMatchState.failure(Object error) {
    return GameMatchState(
      loading: false,
      error: error,
    );
  }

  GameMatchState copyWith({
    MatchState? state,
    PlayerState? blue,
    PlayerState? red,
    bool? listenInput,
    bool? loading,
    Object? error,
    bool clearError = false,
  }) {
    return GameMatchState(
      state: state ?? this.state,
      blue: blue ?? this.blue,
      red: red ?? this.red,
      listenInput: listenInput ?? this.listenInput,
      loading: loading ?? this.loading,
      error: clearError ? null : error ?? this.error,
    );
  }
}
