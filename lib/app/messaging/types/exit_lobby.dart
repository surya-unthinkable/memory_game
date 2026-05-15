import 'dart:typed_data' show Uint8List;

import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';


enum ExitReason {
  unknown,
  voluntary,
  network,
  kicked,
}

class ExitLobbyMessage implements HasEncodableMessage {
  final ExitReason reason;

  ExitLobbyMessage(this.reason);

  static MessageType get mType => MessageType.exitLobby;

  factory ExitLobbyMessage.fromBytes(Uint8List bytes) {
    final reason = ExitReason.values[bytes[0]];
    return ExitLobbyMessage(reason);
  }

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() {
    return Uint8List.fromList([reason.index & 0xF]);
  }

  static void register() {
    MessageRegistery.register(
      ExitLobbyMessage.mType,
      ExitLobbyMessage.fromBytes as MessageBuilder
    );
  }
}
