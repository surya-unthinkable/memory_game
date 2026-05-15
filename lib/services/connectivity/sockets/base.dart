import 'dart:async';
import 'dart:io';

import 'package:memory_game/services/logging.dart';
import 'package:memory_game/utils/models.dart';
import 'package:memory_game/utils/streams/bi_channel.dart';


/// [AbstractSocket] provides a common abstraction for TCP and UDP socket objects
abstract class AbstractSocket<In, Out> {

  /// Id associated with the socket.
  final String uid;

  /// Completer to make sure that object is properly initialised
  Completer<void>? _ready;

  /// Callback when socket binds to some address
  final void Function(InternetAddress, int)? _onConnect;

  /// Callback when socket closes connection or unbinds.
  final void Function()? _onClose;

  /// Indicates if socket is initialised
  bool get isRunning;

  /// Wait before using the channel. You must call [start] before using this.
  Future<void> get ready => _ready!.future;

  /// Address of binded socket
  InternetAddress? get address;

  /// Port of binded socket
  int? get port;

  /// Endpoint of binded socket
  SocketEndpoint? get endpoint;

  /// Channel to send/recv messages
  BiChannelStream<In, Out>? _channel;

  /// Use when running.
  BiChannelStream<In, Out>? get channel => _channel!;

  AbstractSocket({
    required this.uid,
    void Function(InternetAddress, int)? onConnect,
    void Function()? onClose,
  }) : _onConnect = onConnect,
    _onClose = onClose;

  /// Initialises the socket object. It consist of 3 phases: [preStart], [inStart] and
  /// [postStart].
  Future<void> start(InternetAddress address, [int port = 0]) async {
    assert(!isRunning, "Socket already running");
    _ready = Completer();
    await preStart();
    await inStart(address, port);
    await postStart();
    _ready!.complete();
  }

  /// Before socket initialization
  Future<void> preStart() async {}

  /// Initialise socket here.
  Future<void> inStart(InternetAddress address, int port) async {
    _onConnect?.call(address, port);
    _channel = BiChannelStream<In, Out>();
  }

  /// After socket initialization
  Future<void> postStart() async {
    late final StreamSubscription<Out> sub;
     sub = channel!.outgoingStream.listen(
      write,
      onError: onError,
      onDone: () => sub.cancel(),
    );
  }

  /// Closes the socket object. It consists of 3 phases: [preStop], [inStop] and
  /// [postStop]
  Future<void> stop() async {
    await preStop();
    await inStop();
    await postStop();
    _ready = null;
  }

  /// Before socket de-initialization
  Future<void> preStop() async {}

  /// De initialise socket
  Future<void> inStop() async {}

  /// After socket de-initialization
  Future<void> postStop() async {
    _onClose?.call();

    _channel!.close();
    _channel = null;
  }

  /// Send data out from stream to remote socket.
  void write(Out event);

  /// Error caused while listening for event
  void onError(Object error, [StackTrace? st]) {
    AppLogger.e(error.toString(), uid, error, st);
  }

  Future<void> dispose() async {
    await stop();
  }
}
