import 'dart:io';
import 'dart:typed_data';

import 'package:memory_game/utils/models.dart';
import 'package:memory_game/services/logging.dart';
import 'registery.dart';
import 'protocols.dart';
import 'enums.dart';


/// [NetworkMessage] is a common class for messages that can be sent over the network and
/// implements [HasEncodableMessage] interface.
///
/// Structure:
/// ```
/// | 0 1 2 3 4 5 6 7 | 0 1 2 3 4 5 6 7 | 0 1 2 3 4 5 6 7 | ............... |
/// +-----------------+-----------------+-----------------+-----------------+
/// |   MessageType   |            PayloadLength          |.    Data ....   |
/// +-----------------+-----------------+-----------------+-----------------+
/// ```
class NetworkMessage<T extends HasEncodableMessage> implements HasEncode {
  static const tag = "NETWORK_MESSAGE";

  /// The endpoint of the source/destination socket.
  final SocketEndpoint endpoint;

  /// Message sent over the network.
  final T message;

  NetworkMessage(this.endpoint, this.message);

  static const maxSize = 0xFFFF;
  static const headerSize = 3;
  static const payloadSize = maxSize - headerSize;

  /// [encode] converts message to bytes that can be sent over the network.
  @override
  Uint8List encode() {
    final type = 0xFF & message.type.index;
    final data = message.encode();
    final length = ByteData(2)..setUint16(0, data.length, Endian.big);

    final bytes = Uint8List.fromList([
      type,
      ...length.buffer.asUint8List(),
      ...data,
    ]);

    // For protocol safety
    assert(data.length < payloadSize, "Payload size exceeded its limit");
    assert(bytes.length - data.length == headerSize, "Header size changed");

    return bytes;
  }

  /// Provides [Datagram] object
  Datagram toDatagram() => Datagram(encode(), endpoint.host, endpoint.port);

  /// Builds [NetworkMessage] instance from network data stream.
  static Stream<NetworkMessage> decode(
    Stream<Uint8List> source,
    SocketEndpoint endpoint,
    MessageBuilder? Function(MessageType) builderProvider,
  ) async* {
    final buffer = BytesBuilder();
    await for (final chunk in source) {
      buffer.add(chunk);

      while (true) {
        final bytes = buffer.toBytes();

        if (bytes.length < headerSize) break;

        final type = bytes[0];
        final length = (bytes[1] << 8) | bytes[2];

        if (bytes.length < headerSize + length) break;

        final payload = Uint8List.sublistView(bytes, headerSize, headerSize + length);

        final msgType = MessageType.values[type];
        final msgBuilder = builderProvider(msgType);

        if (msgBuilder != null) {
          try {
            final message = msgBuilder(payload);
            yield NetworkMessage(endpoint, message);
          } catch (err, st) {
            AppLogger.f("Failed to parse payload for $msgType", tag, err, st);
          }
        } else {
          AppLogger.e("MessageBuilder for $msgType not found", tag);
        }

        buffer.clear();
        buffer.add(bytes.sublist(headerSize + length));
      }
    }
  }
}
