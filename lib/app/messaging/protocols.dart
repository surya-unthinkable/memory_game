import 'dart:typed_data' show Uint8List;

import 'enums.dart';

/// Serialise data into bytes.
abstract interface class HasEncode {
  Uint8List encode();
}

/// Required to distinguish the kind of message.
abstract interface class IsMessage {
  MessageType get type;
}

/// Protocol followed by a message that is serialised and sent over the network.
abstract interface class HasEncodableMessage extends HasEncode implements IsMessage {}
