import 'dart:io';
import 'dart:async';

import 'package:memory_game/services/logging.dart';
import 'package:memory_game/utils/models.dart';
import 'base.dart';


class UDPSocket extends AbstractSocket<Datagram, Datagram> {
  RawDatagramSocket? _socket;
  StreamSubscription<RawSocketEvent>? _sub;
  InternetAddress? _group;

  UDPSocket({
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
  Future<void> inStart(InternetAddress address, int port) async {
    _socket = await RawDatagramSocket.bind(address, port);
    AppLogger.d("UDP socket started at ($address, ${this.port})", uid);

    if (address.isMulticast) {
      AppLogger.i("Address is multicast address: $address", uid);
      await _setupMulticast();
    }
    await super.inStart(address, port);

    _sub = _socket?.listen((event) {
      if (event == RawSocketEvent.read) _read();
    }, onError: onError, cancelOnError: false);
  }

  Future<void> _setupMulticast() async {
    final host = address?.address;
    assert(host != null);
    try {
      final group = await InternetAddress.lookup(host!);
      if (group.firstOrNull != null) {
        _socket?.joinMulticast(group.first);
        AppLogger.d("UDP socket joined multicast group: ${group.first.address}", uid);
        _socket?.multicastLoopback = false;
        _group = group.first;
      }
    } catch (err, st) {
      AppLogger.e("UDP socket failed to join multicast", uid, err, st);
    }
  }

  @override
  Future<void> inStop() async {
    _sub?.cancel();
    try {
      if (_group != null) {
        _socket?.leaveMulticast(_group!);
        AppLogger.d("Left multicast group ${_group?.address}");
      }
    } catch (err, st) {
      AppLogger.e("Failed to leave multicast group ${_group?.address}", err, st);
    }
    _socket?.close();
    await super.inStop();
    AppLogger.d("UDP socket closed", uid);
  }

  @override
  void write(Datagram datagram) {
    var data = datagram.data;
    final length = data.length;
    final address = datagram.address.address;
    final port = datagram.port;
    assert(_socket != null);
    while (data.isNotEmpty) {
      final sent = _socket!.send(data, datagram.address, datagram.port);
      data = data.sublist(sent, data.length);
    }
    AppLogger.d("UDP socket sent $length bytes to ($address, $port)", uid);
  }

  void _read() {
    final datagram = _socket?.receive();
    if (datagram != null) {
      final length = datagram.data.length;
      final address = datagram.address.address;
      final port = datagram.port;
      AppLogger.d("UDP socket received $length bytes from ($address, $port)", uid);
      if (datagram.address != this.address) channel?.addIncoming(datagram);
    }
  }

  @override
  Future<void> stop() async {
    await super.stop();
    AppLogger.d("UDP socket stopped", uid);
  }
}
