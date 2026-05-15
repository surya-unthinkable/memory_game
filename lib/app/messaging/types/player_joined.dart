import 'dart:typed_data' show Uint8List;

import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/utils/convert.dart';
import 'package:memory_game/utils/models.dart';
import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';

part 'player_joined.g.dart';


@JsonSerializable()
final class PlayerJoinedMessage implements HasEncodableMessage, LobbyPlayerView {

  @override
  final String name;

  @override
  final String? avatar;

  @override
  final PlayerType playerType;

  @override
  SocketEndpoint? get endpoint => null;

  @override
  bool get isReady => false;

  PlayerJoinedMessage({
    required this.name,
    this.avatar,
    required this.playerType,
  });

  factory PlayerJoinedMessage.fromLobbyPlayer(LobbyPlayerModel model) {
    return PlayerJoinedMessage(
      name: model.name,
      avatar: model.avatar,
      playerType: model.playerType,
    );
  }

  factory PlayerJoinedMessage.fromJson(Map<String, dynamic> json) {
    return _$PlayerJoinedMessageFromJson(json);
  }

  factory PlayerJoinedMessage.fromBytes(Uint8List bytes) {
    final json = JsonConvert.decode(bytes);
    return PlayerJoinedMessage.fromJson(json);
  }

  static MessageType get mType => MessageType.playerJoined;

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() => JsonConvert.encode(toJson());

  Map<String, dynamic> toJson() {
    return _$PlayerJoinedMessageToJson(this);
  }

  static void register() {
    MessageRegistery.register(
      PlayerJoinedMessage.mType,
      PlayerJoinedMessage.fromBytes as MessageBuilder
    );
  }
}
