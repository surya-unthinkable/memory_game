import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/match.dart';
import 'service.dart';


/// Manages ongoing matches.
class MatchManager {
  final ServerService server;
  final Map<String, MatchModel> _matches;

  MatchManager(this.server)
    : _matches = {};

  String create(LobbyModel lobby) {
    final match = MatchModel.fromLobbyWithRandom(lobby);
    _matches[lobby.code] = match;
    return lobby.code;
  }

  void remove(String key) {
    _matches.remove(key);
  }
}
