import 'package:memory_game/resources/values/enums.dart';


class LobbyMatchNavDataModel {
  final LobbyMode lobbyMode;
  final MatchMode? matchMode;

  const LobbyMatchNavDataModel({
    required this.lobbyMode,
    this.matchMode,
  });
}
