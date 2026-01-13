import '../constants/enums.dart';


class PlayerModel {
  final PlayerType type;
  int score = 0;

  factory PlayerModel.blue() {
    return PlayerModel._(type: PlayerType.blue);
  }

  factory PlayerModel.red() {
    return PlayerModel._(type: PlayerType.red);
  }

  PlayerModel._({
    required this.type,
  });
}
