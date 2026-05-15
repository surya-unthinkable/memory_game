import 'dart:typed_data' show Uint8List;

import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/user.dart';
import 'package:memory_game/utils/convert.dart';
import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';

part 'player_intro.g.dart';


@JsonSerializable()
final class PlayerIntroMessage implements HasEncodableMessage, AbstractUserModel {

  @override
  final String name;

  @override
  final String? avatar;

  PlayerIntroMessage({
    required this.name,
    this.avatar,
  });

  factory PlayerIntroMessage.fromBytes(Uint8List bytes) {
    final json = JsonConvert.decode(bytes);
    return PlayerIntroMessage.fromJson(json);
  }

  factory PlayerIntroMessage.fromJson(Map<String, dynamic> json) {
    return _$PlayerIntroMessageFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$PlayerIntroMessageToJson(this);
  }

  @override
  Uint8List encode() => JsonConvert.encode(toJson());

  static MessageType get mType => MessageType.playerIntro;

  @override
  MessageType get type => mType;

  static register() {
    MessageRegistery.register(
      PlayerIntroMessage.mType,
      PlayerIntroMessage.fromBytes as MessageBuilder
    );
  }
}
