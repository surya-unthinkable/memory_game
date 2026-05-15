import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/repository/client/index.dart';
import 'package:memory_game/app/repository/client/remote_client.dart';
import 'package:memory_game/app/server/proxy.dart';
import 'package:memory_game/app/server/service.dart';
import 'package:memory_game/di.dart';
import 'package:memory_game/resources/strings/tags.dart';
import 'package:memory_game/services/connectivity/network.dart';


class LobbyShellWidget extends StatefulWidget {
  final bool isHost;
  final Widget child;

  const LobbyShellWidget({
    super.key,
    required this.isHost,
    required this.child,
  });

  @override
  State<LobbyShellWidget> createState() => _LobbyShellWidgetState();
}

class _LobbyShellWidgetState extends State<LobbyShellWidget> {

  late ServerProxy _server;
  late AbstractRemoteClientRepo _client;

  @override
  void initState() {
    super.initState();

    final manager = Di.service<NetworkService>().manager;
    _server = ServerProxy(Di.service<ServerService>());

    _client = widget.isHost
      ? HostClientRepo(
          server: _server,
        ) as AbstractRemoteClientRepo
      : PeerClientRepo(
          gameSocket: manager.getOrCreateTcpClient(LogTags.gameClient),
          clientSock: manager.getOrCreateUdpSocket(LogTags.lobbyClient),
          searchSock: manager.getOrCreateUdpSocket(LogTags.searchLobbyClient),
        ) as AbstractRemoteClientRepo;
  }

  @override
  void dispose() {
    _client.dispose();
    _server.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: _client),
      ],
      child: widget.child,
    );
  }
}
