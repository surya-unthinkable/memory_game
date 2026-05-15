// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LobbyPlayerViewModel _$LobbyPlayerViewModelFromJson(
        Map<String, dynamic> json) =>
    LobbyPlayerViewModel(
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      playerType: $enumDecode(_$PlayerTypeEnumMap, json['playerType']),
      isReady: json['isReady'] as bool,
    );

Map<String, dynamic> _$LobbyPlayerViewModelToJson(
        LobbyPlayerViewModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'avatar': instance.avatar,
      'playerType': _$PlayerTypeEnumMap[instance.playerType]!,
      'isReady': instance.isReady,
    };

const _$PlayerTypeEnumMap = {
  PlayerType.blue: 'blue',
  PlayerType.red: 'red',
};

MatchPlayerViewModel _$MatchPlayerViewModelFromJson(
        Map<String, dynamic> json) =>
    MatchPlayerViewModel(
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      playerType: $enumDecode(_$PlayerTypeEnumMap, json['playerType']),
      trueColor: json['trueColor'] as bool,
      score: (json['score'] as num).toInt(),
    );

Map<String, dynamic> _$MatchPlayerViewModelToJson(
        MatchPlayerViewModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'avatar': instance.avatar,
      'playerType': _$PlayerTypeEnumMap[instance.playerType]!,
      'trueColor': instance.trueColor,
      'score': instance.score,
    };
