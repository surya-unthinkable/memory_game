import 'dart:typed_data' show Uint8List;

import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/utils/convert.dart';
import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';

part 'lobby_info.g.dart';


@JsonSerializable()
final class LobbyInfoMessage extends LobbyInfo implements HasEncodableMessage {

  LobbyInfoMessage({
    required super.name,
    required super.address,
    required super.port,
    required super.capacity,
    required super.available,
  });

  factory LobbyInfoMessage.fromLobbyInfo(LobbyInfo model) {
    return LobbyInfoMessage(
      name: model.name,
      address: model.address,
      port: model.port,
      capacity: model.capacity,
      available: model.available,
    );
  }

  factory LobbyInfoMessage.fromJson(Map<String, dynamic> json) {
    return _$LobbyInfoMessageFromJson(json);
  }

  factory LobbyInfoMessage.fromBytes(Uint8List bytes) {
    final json = JsonConvert.decode(bytes);
    return LobbyInfoMessage.fromJson(json);
  }

  static MessageType get mType => MessageType.lobbyInfo;

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() => JsonConvert.encode(toJson());

  Map<String, dynamic> toJson() {
    return _$LobbyInfoMessageToJson(this);
  }

  static void register() {
    MessageRegistery.register(
      LobbyInfoMessage.mType,
      LobbyInfoMessage.fromBytes as MessageBuilder
    );
  }
}
