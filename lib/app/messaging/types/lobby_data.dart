import 'dart:typed_data' show Uint8List;

import 'package:json_annotation/json_annotation.dart';
import 'package:memory_game/app/models/lobby.dart';
import 'package:memory_game/app/models/player.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/utils/convert.dart';
import 'package:memory_game/utils/models.dart';
import '../enums.dart';
import '../protocols.dart';
import '../registery.dart';

part 'lobby_data.g.dart';



@JsonSerializable()
final class LobbyDataMessage implements HasEncodableMessage, LobbyView {

  @override
  final String code;

  @override
  final int maxPlayers;

  @override
  final int minPlayers;

  @override
  final List<LobbyPlayerViewModel> players;

  @override
  final MatchMode mode;

  @override
  final SocketEndpoint endpoint;

  LobbyDataMessage({
    required this.code,
    required this.maxPlayers,
    required this.minPlayers,
    required this.players,
    required this.mode,
    required this.endpoint,
  });

  factory LobbyDataMessage.fromLobby(LobbyModel model) {
    return LobbyDataMessage(
      code: model.code,
      maxPlayers: model.maxPlayers,
      minPlayers: model.minPlayers,
      players: model.players.map(LobbyPlayerViewModel.fromLobbyPlayer).toList(),
      mode: model.mode,
      endpoint: model.endpoint,
    );
  }

  factory LobbyDataMessage.fromJson(Map<String, dynamic> json) {
    return _$LobbyDataMessageFromJson(json);
  }

  factory LobbyDataMessage.fromBytes(Uint8List bytes) {
    final json = JsonConvert.decode(bytes);
    return LobbyDataMessage.fromJson(json);
  }

  static MessageType get mType => MessageType.lobbyData;

  @override
  MessageType get type => mType;

  @override
  Uint8List encode() => JsonConvert.encode(toJson());

  Map<String, dynamic> toJson() {
    return _$LobbyDataMessageToJson(this);
  }

  static void register() {
    MessageRegistery.register(
      LobbyDataMessage.mType,
      LobbyDataMessage.fromBytes as MessageBuilder
    );
  }
}
