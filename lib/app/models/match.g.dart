// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchViewModel _$MatchViewModelFromJson(Map<String, dynamic> json) =>
    MatchViewModel(
      code: json['code'] as String,
      mode: $enumDecode(_$MatchModeEnumMap, json['mode']),
      cards: (json['cards'] as List<dynamic>)
          .map((e) => CardViewModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      positions: (json['positions'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      visible: (json['visible'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toSet(),
      matched: (json['matched'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toSet(),
      blue: MatchPlayerViewModel.fromJson(json['blue'] as Map<String, dynamic>),
      red: MatchPlayerViewModel.fromJson(json['red'] as Map<String, dynamic>),
      turnOf: $enumDecode(_$PlayerTypeEnumMap, json['turnOf']),
      gameover: json['gameover'] as bool,
      winner: $enumDecodeNullable(_$PlayerTypeEnumMap, json['winner']),
      endpoint:
          SocketEndpoint.fromJson(json['endpoint'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MatchViewModelToJson(MatchViewModel instance) =>
    <String, dynamic>{
      'code': instance.code,
      'mode': _$MatchModeEnumMap[instance.mode]!,
      'cards': instance.cards,
      'positions': instance.positions,
      'visible': instance.visible.toList(),
      'matched': instance.matched.toList(),
      'turnOf': _$PlayerTypeEnumMap[instance.turnOf]!,
      'gameover': instance.gameover,
      'winner': _$PlayerTypeEnumMap[instance.winner],
      'blue': instance.blue,
      'red': instance.red,
      'endpoint': instance.endpoint,
    };

const _$MatchModeEnumMap = {
  MatchMode.easy: 'easy',
  MatchMode.normal: 'normal',
  MatchMode.hard: 'hard',
};

const _$PlayerTypeEnumMap = {
  PlayerType.blue: 'blue',
  PlayerType.red: 'red',
};
