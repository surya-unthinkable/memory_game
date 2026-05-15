// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lobby_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LobbyInfoMessage _$LobbyInfoMessageFromJson(Map<String, dynamic> json) =>
    LobbyInfoMessage(
      name: json['name'] as String,
      address: json['address'] as String,
      port: (json['port'] as num).toInt(),
      capacity: (json['capacity'] as num).toInt(),
      available: (json['available'] as num).toInt(),
    );

Map<String, dynamic> _$LobbyInfoMessageToJson(LobbyInfoMessage instance) =>
    <String, dynamic>{
      'name': instance.name,
      'capacity': instance.capacity,
      'available': instance.available,
      'address': instance.address,
      'port': instance.port,
    };
