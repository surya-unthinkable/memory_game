import 'dart:async';
import 'dart:io';

import 'package:memory_game/utils/functions.dart';
import 'package:memory_game/utils/models.dart';
import 'sockets/base.dart';
import 'sockets/tcp_client.dart';
import 'sockets/tcp_server.dart';
import 'sockets/udp_socket.dart';


typedef SocketConnectCallback = void Function(InternetAddress, int);
typedef SocketCloseCallback = void Function();
typedef AbstractSocketBuilder<In, Out> = AbstractSocket<In, Out> Function(
  String uid,
  SocketConnectCallback onConnect,
  SocketCloseCallback onClose,
);

abstract class AbstractSocketFactory {
  UDPSocket createUdpSocket(
    String key,
    SocketConnectCallback onConnect,
    SocketCloseCallback onClose
  );

  TCPClient createTcpClient(
    String key,
    SocketConnectCallback onConnect,
    SocketCloseCallback onClose
  );

  TCPServer createTcpServer(
    String key,
    SocketConnectCallback onConnect,
    SocketCloseCallback onClose
  );
}


class SocketFactory extends AbstractSocketFactory {
  @override
  UDPSocket createUdpSocket(
    String uid,
    SocketConnectCallback onConnect,
    SocketCloseCallback onClose,
  ) => UDPSocket(uid: uid, onConnect: onConnect, onClose: onClose);

  @override
  TCPClient createTcpClient(
    String key,
    SocketConnectCallback onConnect,
    SocketCloseCallback onClose,
  ) {
    // TODO: implement createTcpClient
    throw UnimplementedError();
  }

  @override
  TCPServer createTcpServer(
    String key,
    SocketConnectCallback onConnect,
    SocketCloseCallback onClose,
  ) {
    // TODO: implement createTcpServer
    throw UnimplementedError();
  }

}

class SocketRegistry {
  final sockets = <String, AbstractSocket>{};
  final endpoints = <SocketEndpoint, String>{};

  void register(AbstractSocket socket) {
    assert(!sockets.keys.contains(socket.uid));
    sockets[socket.uid] = socket;
  }

  AbstractSocket? getSocketByEndpoint(SocketEndpoint ep) {
    final id = endpoints[ep];
    return id != null ? sockets[id] : null;
  }

  AbstractSocket? getSocketByUid(String uid) => sockets[uid];

  void unregister(String id) {
    sockets.remove(id);
    endpoints.removeWhere((k, v) => v == id);
  }

  FutureOr<void> dispose() async {
    final socks = endpoints.values.map((uid) => sockets[uid]!);
    await Future.forEach(socks, (s) => s.dispose());
  }
}


class SocketManager {
  final AbstractSocketFactory _factory;
  final SocketRegistry _registry;
  late final Iterator<int> _uid;

  SocketManager(
    AbstractSocketFactory factory,
    SocketRegistry registry,
  ) : _factory = factory,
      _registry = registry
  {
    _uid = countSequence().iterator;
  }

  UDPSocket getOrCreateUdpSocket(String? uid) {
    final key = 'UDP-${_uid.current}';
    final UDPSocket socket = uid == null
      ? _create(key, _factory.createUdpSocket) as UDPSocket
      : _registry.getSocketByUid(uid) as UDPSocket;
    if (uid != null) _uid.moveNext();
    return socket;
  }

  TCPClient getOrCreateTcpClient(String? uid) {
    final key = 'TCP-CLIENT-${_uid.current}';
    final TCPClient socket = uid == null
      ? _create(key, _factory.createTcpClient) as TCPClient
      : _registry.getSocketByUid(uid) as TCPClient;
    if (uid != null) _uid.moveNext();
    return socket;
  }

  TCPServer getOrCreateTcpServer(String? uid) {
    final key = 'TCP-SERVER-${_uid.current}';
    final TCPServer socket = uid == null
      ? _create(key, _factory.createTcpServer) as TCPServer
      : _registry.getSocketByUid(uid) as TCPServer;
    if (uid != null) _uid.moveNext();
    return socket;
  }

  AbstractSocket _create(String uid, AbstractSocketBuilder builder) {
    late AbstractSocket socket;
    socket = builder(
      uid,
      (address, port) => _onConnect(socket, SocketEndpoint.udp(address, port)),
      () => _onClose(uid),
    );
    _registry.register(socket);
    return socket;
  }

  void _onConnect(AbstractSocket socket, SocketEndpoint ep) {
    _registry.endpoints[ep] = socket.uid;
  }

  void _onClose(String uid) {
    _registry.unregister(uid);
  }

  FutureOr<void> _closeAllSockets() async {
    _registry.dispose();
  }

  void dispose() {
    _closeAllSockets();
  }
}

class NetworkService {
  final SocketManager manager;

  const NetworkService(this.manager);

  void dispose() {
    manager.dispose();
  }
}
