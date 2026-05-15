import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/utils/models.dart';


/// [LocalPlayer] for local player state
class LocalPlayer implements MatchPlayerModel {

  @override
  final PlayerType playerType;

  @override
  int score = 0;

  LocalPlayer._(this.playerType);

  factory LocalPlayer.blue() {
    return LocalPlayer._(PlayerType.blue);
  }

  factory LocalPlayer.red() {
    return LocalPlayer._(PlayerType.red);
  }

  @override
  String get name => playerType.name;

  @override
  String? get avatar => null;

  @override
  SocketEndpoint? endpoint;

  @override
  bool get trueColor => true;
}
