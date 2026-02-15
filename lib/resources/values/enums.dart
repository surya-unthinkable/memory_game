import 'constants.dart';

/// [ConnState] refers to connections state
enum ConnState {
  notConnected,
  connecting,
  connected,
  disconnected,
  failed,
}


/// [ActionState] refers to the state of performed action
enum ActionState {
  notRunning,
  inProgress,
  completed,
  failed,
}


/// [MatchMode] states the difficulty level of the match
enum MatchMode {
  easy(AppConstants.easyModeCount),
  normal(AppConstants.normalModeCount),
  hard(AppConstants.hardModeCount);

  /// provides the total number of cards (unique)
  final int count;

  /// pProvides associated [int] value
  int get value => index;

  /// [MatchMode] from associated value
  factory MatchMode.fromValue(int value) {
    return MatchMode.values[value];
  }

  /// Provides arrangement of cards in view
  List<int> asArray() => (switch (this) {
    MatchMode.easy => AppConstants.easyModeShape,
    MatchMode.normal => AppConstants.normalModeShape,
    MatchMode.hard => AppConstants.hardModeShape,
  });

  const MatchMode(this.count);
}


/// [PlayerType] refers to a unique player in the match
enum PlayerType {
  blue,
  red;

  /// Provides associated [int] value
  int get value => index;

  /// [PlayerType] from associated value
  factory PlayerType.fromValue(int value) {
    return PlayerType.values[value];
  }

  /// Provides the other opponent
  PlayerType get other => this == PlayerType.red ? PlayerType.blue : PlayerType.red;
}


/// [LobbyMode] refers to the lobby
enum LobbyMode {
  create,
  join,
}
