import 'dart:async';
import 'dart:io';

import 'package:memory_game/app/messaging/index.dart';
import 'package:memory_game/services/connectivity/network.dart';
import 'package:memory_game/services/connectivity/sockets/udp_socket.dart';
import 'package:memory_game/utils/streams/transformers.dart';


/// Provides transport services to server and manages the connections.
class TransportService {

  /// Network service for socket objects.
  final NetworkService network;

  /// Server socket actively listening for messages in local network.
  final UDPSocket socket;

  final StreamController<NetworkMessage> _controller;

  /// Provides stream of incoming messages.
  Stream<NetworkMessage> get incoming => _controller.stream;

  TransportService(this.network)
    : _controller = StreamController<NetworkMessage>.broadcast(),
      socket = network.manager.getOrCreateUdpSocket('UDP-SERVER');

  /// Tells wether server is active
  bool get isRunning => socket.isRunning;

  /// Starts the server.
  FutureOr<void> start(InternetAddress address, int port) async {
    socket.start(address, port);
    await socket.ready;

    final transformer = DatagramToNetworkMessageTransformer(MessageRegistery.builder);
    late final StreamSubscription<NetworkMessage> sub;
    sub = socket.channel!.incoming.transform(transformer).listen(
      (m) => _controller.add(m),
      onDone: () => sub.cancel(),
    );
  }

  /// Stops the server.
  Future<void> stop() async {
    await socket.stop();
  }

  FutureOr<void> dispose() async {
    if (socket.isRunning) await stop();
    _controller.close();
  }
}
