import 'package:memory_game/app/messaging/index.dart';
import 'package:memory_game/app/messaging/types/index.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/utils/models.dart';


/// Abstract base class for implementing [ServerEvent].
abstract class ServerEvent {
  NetworkMessage toNetworkMessage(SocketEndpoint ep);
}

/// Lobby discovery event
final class DiscoverLobbyServerEvent extends ServerEvent {
  final LobbyInfo info;

  DiscoverLobbyServerEvent(this.info);

  @override
  NetworkMessage<LobbyInfoMessage> toNetworkMessage(SocketEndpoint ep) {
    final message = LobbyInfoMessage.fromLobbyInfo(info);
    return NetworkMessage(ep, message);
  }
}
