import 'package:memory_game/resources/values/enums.dart';


/// [PlayerState] provides readonly abstraction for its mutable implementation
abstract interface class PlayerState {
  PlayerType get type;
  int get score;
}


/// [PlayerPlayer] is mutable player state implementing [PlayerState]
class PlayerPlayer implements PlayerState {
  final PlayerType _type;
  int _score = 0;

  PlayerPlayer._(PlayerType type) : _type = type;

  factory PlayerPlayer.blue() {
    return PlayerPlayer._(PlayerType.blue);
  }

  factory PlayerPlayer.red() {
    return PlayerPlayer._(PlayerType.red);
  }

  void addScore([int amt = 1]) {
    _score += amt;
  }

  @override
  PlayerType get type => _type;

  @override
  int get score => _score;

  Map<String, dynamic> asMap() {
    return {
      'type': type.value,
      'score': score,
    };
  }
}
