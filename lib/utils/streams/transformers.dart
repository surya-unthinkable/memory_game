import 'dart:io';
import 'dart:async';
import 'dart:typed_data';

import 'package:memory_game/app/messaging/enums.dart';
import 'package:memory_game/app/messaging/message.dart';
import 'package:memory_game/app/messaging/protocols.dart';
import 'package:memory_game/utils/models.dart';


/// [BytesToNetworkMessageTransformer] transforms incoming [Uint8List] bytes from server
/// to [NetworkMessage] object for TCP.
class BytesToNetworkMessageTransformer
extends StreamTransformerBase<Uint8List, NetworkMessage> {

  final SocketEndpoint endpoint;
  final HasEncodableMessage Function(Uint8List)? Function(MessageType) builderProvider;

  BytesToNetworkMessageTransformer(this.endpoint, this.builderProvider);

  @override
  Stream<NetworkMessage> bind(Stream<Uint8List> source) {
    return NetworkMessage.decode(source, endpoint, builderProvider);
  }
}

/// [DatagramToNetworkMessageTransformer] transforms incoming [Datagram] object from server
/// to [NetworkMessage] object
class DatagramToNetworkMessageTransformer
extends StreamTransformerBase<Datagram, NetworkMessage> {

  final HasEncodableMessage Function(Uint8List)? Function(MessageType) builderProvider;

  DatagramToNetworkMessageTransformer(this.builderProvider);

  @override
  Stream<NetworkMessage> bind(Stream<Datagram> source) {
    return source.asyncExpand((datagram) {
      return NetworkMessage.decode(
        Stream.value(datagram.data),
        SocketEndpoint.fromDatagram(datagram),
        builderProvider,
      );
    });
  }
}
