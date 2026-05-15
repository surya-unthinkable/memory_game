import 'dart:typed_data' show Uint8List;

import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/user.dart';
import 'package:memory_game/utils/convert.dart';
import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';

part 'join_lobby.g.dart';


@JsonSerializable()
final class JoinLobbyMessage implements HasEncodableMessage, AbstractUserModel {

  @override
  final String name;

  @override
  final String? avatar;

  JoinLobbyMessage({
    required this.name,
    this.avatar,
  });

  factory JoinLobbyMessage.fromBytes(Uint8List bytes) {
    final json = JsonConvert.decode(bytes);
    return JoinLobbyMessage.fromJson(json);
  }

  factory JoinLobbyMessage.fromJson(Map<String, dynamic> json) {
    return _$JoinLobbyMessageFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$JoinLobbyMessageToJson(this);
  }

  @override
  Uint8List encode() => JsonConvert.encode(toJson());

  static MessageType get mType => MessageType.joinLobby;

  @override
  MessageType get type => mType;

  static register() {
    MessageRegistery.register(
      JoinLobbyMessage.mType,
      JoinLobbyMessage.fromBytes as MessageBuilder
    );
  }
}
