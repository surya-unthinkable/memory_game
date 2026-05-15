import 'dart:io';
import 'dart:async';

import 'package:memory_game/app/messaging/registery.dart';
import 'package:memory_game/app/messaging/types/index.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/strings/tags.dart';
import 'package:memory_game/resources/values/constants.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/services/connectivity/sockets/udp_socket.dart';
import 'package:memory_game/services/connectivity/sockets/tcp_client.dart';
import 'package:memory_game/services/logging.dart';
import 'package:memory_game/app/messaging/message.dart';
import 'package:memory_game/services/storage/hive_db.dart';
import 'package:memory_game/utils/models.dart';
import 'package:memory_game/utils/network.dart';
import 'package:memory_game/utils/streams/transformers.dart';
import 'remote_client.dart';


/// [PeerClientRepo] provides implementation for online/LAN based game for peer
class PeerClientRepo extends AbstractRemoteClientRepo<NetworkMessage> {
  static const _tag = LogTags.peerClient;

  final UDPSocket _searchSock;
  final UDPSocket _clientSock;
  final TCPClient _gameSock;

  // TODO: maybe use network service instead
  StreamSubscription<NetworkMessage>? _searchSockSub;
  StreamSubscription<NetworkMessage>? _clientSockSub;
  StreamSubscription<NetworkMessage>? _gameSockSub;

  ActionState lobbySearchStatus = ActionState.notRunning;

  @override
  bool get isHost => false;

  PeerClientRepo({
    required TCPClient gameSocket,
    required UDPSocket clientSock,
    required UDPSocket searchSock,
  }): _gameSock = gameSocket,
      _clientSock = clientSock,
      _searchSock = searchSock;

  @override
  Future<void> init() async {
    final address = await LocalAddress.any();
    assert(!_clientSock.isRunning && address != null);
    await _clientSock.start(address!, AppConstants.udpPort);

    await _clientSock.ready;
    _clientSockSub = _clientSock
      .channel
      ?.incoming
      .transform(DatagramToNetworkMessageTransformer(MessageRegistery.builder))
      .listen(_listen, cancelOnError: false);

    assert(!_searchSock.isRunning);
    await _searchSock.start(
      InternetAddress(AppConstants.udpMulticastAddress),
      AppConstants.udpMulticastPort,
    );

    _searchSockSub = _searchSock
      .channel
      ?.incoming
      .transform(DatagramToNetworkMessageTransformer(MessageRegistery.builder))
      .listen(_listen, cancelOnError: false);
  }

  @override
  void discoverLobbies() async {
    await _searchSock.ready;
    assert(_searchSock.isRunning);

    final address = _searchSock.address;
    final port = _searchSock.port;
    assert(address is InternetAddress && port is int);

    final ep = SocketEndpoint.udp(address!, port!);
    final msg = SearchLobbyMessage();

    lobbySearchStatus = ActionState.inProgress;
    for (int i=0; i<AppConstants.discoverCount; i++) {
      if(_searchSock.channel == null || lobbySearchStatus != ActionState.inProgress) break;
      _searchSock.channel!.addOutgoing(NetworkMessage(ep, msg).toDatagram());
      await Future.delayed(const Duration(seconds: AppConstants.discoveryWaitSecs));
    }
  }

  @override
  Future<LobbyView?> createLobby(MatchMode mode, LobbyPlayerModel? player) {
    throw UnsupportedError("Creating lobby not supported.");
  }

  @override
  void joinLobby(InternetAddress address, int port) {
    assert(_clientSock.isRunning);

    final user = HiveDB.instance.getUserData();
    assert(user != null);
    final msg = JoinLobbyMessage(
      name: user!.name,
      avatar: user.avatar,
    );

    assert(_clientSock.channel != null);
    final ep = SocketEndpoint.udp(address, port);
    _clientSock.channel!.addOutgoing(NetworkMessage(ep, msg).toDatagram());
  }

  @override
  Future<void> introduce(InternetAddress address, int port) async {
    assert(!_gameSock.isRunning);

    await _gameSock.start(address, port);
    await _gameSock.ready;

    assert(_gameSock.channel != null);
    _gameSockSub = _gameSock.channel!.incoming.listen(_listen, cancelOnError: false);

    final userData = HiveDB.instance.getUserData();
    assert(userData != null);

    final msg = PlayerIntroMessage(
      name: userData!.name,
      avatar: userData.avatar,
    );

    assert(_gameSock.channel != null);
    _gameSock.channel!.addOutgoing(NetworkMessage(_gameSock.endpoint!, msg));

    // TODO: if everything fine stop search lobby socket and client sock
  }

  void _listen(NetworkMessage msg) {
    AppLogger.d('Received ${msg.message.type} from: ${msg.endpoint}', _tag);
    addEvent(msg);
  }

  @override
  void dispose() async {
    lobbySearchStatus = ActionState.notRunning;
    _searchSockSub?.cancel();
    if (_searchSock.isRunning) _searchSock.stop();

    _clientSockSub?.cancel();
    if (_clientSock.isRunning) _clientSock.stop();

    _gameSockSub?.cancel();
    if (_gameSock.isRunning) await _gameSock.stop();
  }

  @override
  void reveal(int index) async {}
}
