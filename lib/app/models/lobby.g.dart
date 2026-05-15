// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lobby.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LobbyViewModel _$LobbyViewModelFromJson(Map<String, dynamic> json) =>
    LobbyViewModel(
      code: json['code'] as String,
      maxPlayers: (json['maxPlayers'] as num).toInt(),
      minPlayers: (json['minPlayers'] as num).toInt(),
      players: (json['players'] as List<dynamic>)
          .map((e) => LobbyPlayerViewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      mode: $enumDecode(_$MatchModeEnumMap, json['mode']),
      endpoint:
          SocketEndpoint.fromJson(json['endpoint'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LobbyViewModelToJson(LobbyViewModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'maxPlayers': instance.maxPlayers,
      'minPlayers': instance.minPlayers,
      'players': instance.players,
      'mode': _$MatchModeEnumMap[instance.mode]!,
      'endpoint': instance.endpoint,
    };

const _$MatchModeEnumMap = {
  MatchMode.easy: 'easy',
  MatchMode.normal: 'normal',
  MatchMode.hard: 'hard',
};
