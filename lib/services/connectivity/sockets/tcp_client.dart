import 'dart:io';
import 'dart:async';

import 'package:memory_game/services/logging.dart';
import 'package:memory_game/app/messaging/index.dart';
import 'package:memory_game/utils/streams/transformers.dart';
import 'package:memory_game/utils/models.dart';
import 'base.dart';


class TCPClient extends AbstractSocket<NetworkMessage, NetworkMessage> {
  Socket? _socket;
  StreamSubscription<NetworkMessage>? _sub;

  TCPClient({
    required super.uid,
    super.onConnect,
    super.onClose,
  });

  @override
  bool get isRunning => _socket != null;

  @override
  InternetAddress? get address => isRunning ? _socket?.address : null;

  @override
  int? get port => isRunning ? _socket?.port : null;

  @override
  SocketEndpoint? get endpoint => isRunning ? SocketEndpoint.tcp(address!, port!) : null;

  @override
  Future<void> inStart(dynamic address, int port) async {
    _socket = await Socket.connect(address, port);
    await super.inStart(address, port);
    AppLogger.d("TCP client ($uid) started at ($address, $port)", uid);

    final ep = SocketEndpoint.tcp(address, port);
    final transformer = BytesToNetworkMessageTransformer(ep, MessageRegistery.builder);
    _sub = _socket?.transform(transformer).listen((msg) {
      channel?.addIncoming(msg);
      AppLogger.d("TCP client sent ${msg.message.type}");
    }, onError: onError, cancelOnError: true);
  }

  @override
  Future<void> inStop() async {
    _sub?.cancel();
    _socket?.close();
    await super.inStop();
    AppLogger.d("TCP client ($uid) closed", uid);
  }

  @override
  void write(NetworkMessage msg) {
    final data = msg.encode();
    _socket?.add(data);
    AppLogger.d("TCP client ($uid) sent ${data.length} bytes", uid);
  }

  @override
  void onError(Object error, [StackTrace? st]) {
    AppLogger.e(error.toString(), uid, error, st);
  }

  @override
  Future<void> stop() async {
    await super.stop();
    AppLogger.d("TCP client ($uid) stopped", uid);
  }
}
