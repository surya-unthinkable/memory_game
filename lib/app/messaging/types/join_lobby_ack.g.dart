// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'join_lobby_ack.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JoinLobbyAckMessage _$JoinLobbyAckMessageFromJson(Map<String, dynamic> json) =>
    JoinLobbyAckMessage(
      name: json['name'] as String,
      address: json['address'] as String,
      port: (json['port'] as num).toInt(),
      capacity: (json['capacity'] as num).toInt(),
      available: (json['available'] as num).toInt(),
    );

Map<String, dynamic> _$JoinLobbyAckMessageToJson(
        JoinLobbyAckMessage instance) =>
    <String, dynamic>{
      'name': instance.name,
      'capacity': instance.capacity,
      'available': instance.available,
      'address': instance.address,
      'port': instance.port,
    };
