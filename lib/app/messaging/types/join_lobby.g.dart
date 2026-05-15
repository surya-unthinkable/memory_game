// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_lobby.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinLobbyMessage _$JoinLobbyMessageFromJson(Map<String, dynamic> json) =>
    JoinLobbyMessage(
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
    );

Map<String, dynamic> _$JoinLobbyMessageToJson(JoinLobbyMessage instance) =>
    <String, dynamic>{
      'name': instance.name,
      'avatar': instance.avatar,
    };
