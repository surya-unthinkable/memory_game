import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/utils/code_gen.dart';
import 'package:memory_game/utils/network.dart';
import 'service.dart';


/// Manages ongoing lobbies and its players.
class LobbyManager {
  final ServerService server;
  late final Map<String, LobbyModel> _lobbies;
  late final CodeGenStrategy _codeGen;

  LobbyManager(this.server)
    : _lobbies = {},
      _codeGen = CodeGen.auto();

  /// Creates a new lobby and provides [LobbyView] if lobby is created.
  Future<LobbyView?> create(MatchMode mode, LobbyPlayerModel? player) async {
    final code = _codeGen.generate();

    final address = await LocalAddress.any();
    if (address == null) return null;

    final tcpServer = server.transport.network.manager.getOrCreateTcpServer(code);
    await tcpServer.start(address, AppConstants.tcpPort);

    final lobby = LobbyModel(
      code: code,
      mode: mode,
      players: [if (player != null) player],
      socket: tcpServer,
    );
    _lobbies[code] = lobby;
    return lobby as LobbyView;
  }

  LobbyModel? get lobby => _lobbies.values.firstOrNull;

  void join(String key, LobbyPlayerModel player) {
    final lobby = _lobbies[key];
    if (lobby == null) return;

    lobby.join(player);
    // TODO: announce new player joined
  }

  void remove(String key) {
    _lobbies.remove(key);
  }
}
