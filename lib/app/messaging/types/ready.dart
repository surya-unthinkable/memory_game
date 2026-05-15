import 'dart:typed_data' show Uint8List;

import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';


final class ReadyMessage implements HasEncodableMessage {
  final bool ready;

  ReadyMessage({
    required this.ready,
  });

  factory ReadyMessage.fromBytes(Uint8List bytes) {
    return ReadyMessage(ready: (bytes[0] & 1) == 1);
  }

  static MessageType get mType => MessageType.joinLobby;

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() {
    return Uint8List.fromList([ready ? 1 : 0]);
  }

  static register() {
    MessageRegistery.register(
      ReadyMessage.mType,
      ReadyMessage.fromBytes as MessageBuilder
    );
  }
}
