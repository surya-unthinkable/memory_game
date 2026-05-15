import 'dart:typed_data' show Uint8List;

import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';


class SearchLobbyMessage implements HasEncodableMessage {
  static MessageType get mType => MessageType.searchLobby;

  SearchLobbyMessage();

  factory SearchLobbyMessage.fromBytes(Uint8List bytes) => SearchLobbyMessage();

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() => Uint8List(0);

  static void register() {
    MessageRegistery.register(
      SearchLobbyMessage.mType,
      SearchLobbyMessage.fromBytes as MessageBuilder
    );
  }
}