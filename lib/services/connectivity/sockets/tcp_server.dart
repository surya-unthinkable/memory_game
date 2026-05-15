import 'dart:io';
import 'dart:async';

import 'package:memory_game/app/messaging/types/exit_lobby.dart';
import 'package:memory_game/services/logging.dart';
import 'package:memory_game/app/messaging/message.dart';
import 'package:memory_game/app/messaging/registery.dart';
import 'package:memory_game/utils/streams/transformers.dart';
import 'package:memory_game/utils/models.dart';
import 'base.dart';


class TCPServer extends AbstractSocket<NetworkMessage, NetworkMessage> {
  ServerSocket? _socket;
  StreamSubscription<Socket>? _socketSub;
  final Map<SocketEndpoint, Socket> clients = {};

  TCPServer({
    required super.uid,
    super.onConnect,
    super.onClose,
  });

  @override
  bool get isRunning => _socket != null;

  @override
  InternetAddress? get address => isRunning ? _socket!.address : null;

  @override
  int? get port => isRunning ? _socket!.port : null;

  @override
  SocketEndpoint? get endpoint => isRunning ? SocketEndpoint.tcp(address!, port!) : null;

  @override
  Future<void> inStart(dynamic address, int port) async {
    _socket = await ServerSocket.bind(address, port);
    _socketSub = _socket?.listen(_handleClient, onError: onError, cancelOnError: false);
    super.inStart(address, port);
  }

  @override
  Future<void> inStop([ExitReason? reason]) async {
    final data = ExitLobbyMessage(reason ?? ExitReason.unknown).encode();
    clients.values.forEach((client) => client.add(data));
    await Future.wait(clients.values.map((client) async {
      await client.done;
      await client.close();
    }));
    _socketSub?.cancel();
    await _socket?.close();
    clients.clear();
    AppLogger.d("TCP server closed", uid);
  }

  void _handleClient(Socket client) {
    final ep = SocketEndpoint.tcp(client.address, client.port);
    assert(clients[ep] == null);
    clients[ep] = client;
    AppLogger.d("New Client connected $ep", uid);

    late final StreamSubscription<dynamic> streamSub;
    final transformer = BytesToNetworkMessageTransformer(ep, MessageRegistery.builder);
    streamSub = client.transform(transformer).listen((data) {
        assert(channel != null);
        channel?.addIncoming(data);
        AppLogger.d("Received ${data.message.type} from $ep", uid);
      },
      onError: onError,
      cancelOnError: false,
      onDone: () {
        streamSub.cancel();
        clients.remove(ep);
      }
    );
  }

  @override
  void write(NetworkMessage msg) {
    final client = clients[msg.endpoint];
    if (client != null) {
      final data = msg.encode();
      client.add(data);
      AppLogger.d("TCP server sent ${msg.message.type} to ${msg.endpoint}", uid);
    }
  }

  @override
  void onError(Object error, [StackTrace? st]) {
    AppLogger.e(error.toString(), uid, error, st);
  }

  @override
  Future<void> stop([ExitReason? reason]) async {
    await inStop(reason);
    await super.stop();
    AppLogger.d("TCP server stopped", uid);
  }
}
