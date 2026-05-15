import 'dart:typed_data' show Uint8List;

import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/utils/convert.dart';
import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';

part 'join_lobby_ack.g.dart';


@JsonSerializable()
final class JoinLobbyAckMessage extends LobbyInfo implements HasEncodableMessage {
  JoinLobbyAckMessage({
    required super.name,
    required super.address,
    required super.port,
    required super.capacity,
    required super.available,
  });

  factory JoinLobbyAckMessage.fromJson(Map<String, dynamic> json) {
    return _$JoinLobbyAckMessageFromJson(json);
  }

  factory JoinLobbyAckMessage.fromBytes(Uint8List bytes) {
    final json = JsonConvert.decode(bytes);
    return JoinLobbyAckMessage.fromJson(json);
  }

  static MessageType get mType => MessageType.joinLobbyAck;

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() => JsonConvert.encode(toJson());

  Map<String, dynamic> toJson() {
    return _$JoinLobbyAckMessageToJson(this);
  }

  static register() {
    MessageRegistery.register(
      JoinLobbyAckMessage.mType,
      JoinLobbyAckMessage.fromBytes as MessageBuilder
    );
  }
}
