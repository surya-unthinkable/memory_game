// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocketEndpoint _$SocketEndpointFromJson(Map<String, dynamic> json) =>
    SocketEndpoint(
      _$InternetAddressFromJson(json['host'] as String),
      (json['port'] as num).toInt(),
      $enumDecode(_$TransportProtoEnumMap, json['proto']),
    );

Map<String, dynamic> _$SocketEndpointToJson(SocketEndpoint instance) =>
    <String, dynamic>{
      'host': _$InternetAddressToJson(instance.host),
      'port': instance.port,
      'proto': _$TransportProtoEnumMap[instance.proto]!,
    };

const _$TransportProtoEnumMap = {
  TransportProto.tcp: 'tcp',
  TransportProto.udp: 'udp',
};
