// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_joined.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerJoinedMessage _$PlayerJoinedMessageFromJson(Map<String, dynamic> json) =>
    PlayerJoinedMessage(
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      playerType: $enumDecode(_$PlayerTypeEnumMap, json['playerType']),
    );

Map<String, dynamic> _$PlayerJoinedMessageToJson(
        PlayerJoinedMessage instance) =>
    <String, dynamic>{
      'name': instance.name,
      'avatar': instance.avatar,
      'playerType': _$PlayerTypeEnumMap[instance.playerType]!,
    };

const _$PlayerTypeEnumMap = {
  PlayerType.blue: 'blue',
  PlayerType.red: 'red',
};
