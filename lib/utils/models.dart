import 'dart:io';

import 'package:json_annotation/json_annotation.dart';

part 'models.g.dart';


/// Transport layer protocols
enum TransportProto {
  tcp,
  udp,
}


InternetAddress _$InternetAddressFromJson(String address) {
  return InternetAddress(address);
}

String _$InternetAddressToJson(InternetAddress address) {
  return address.address;
}

/// Transport layer endpoint
@JsonSerializable()
class SocketEndpoint {

  @JsonKey(fromJson: _$InternetAddressFromJson, toJson: _$InternetAddressToJson)
  final InternetAddress host;
  final int port;
  final TransportProto proto;

  const SocketEndpoint(this.host, this.port, this.proto);

  factory SocketEndpoint.fromDatagram(Datagram d) {
    return SocketEndpoint(d.address, d.port, TransportProto.udp);
  }

  factory SocketEndpoint.udp(InternetAddress host, int port) {
    return SocketEndpoint(host, port, TransportProto.udp);
  }

  factory SocketEndpoint.tcp(InternetAddress host, int port) {
    return SocketEndpoint(host, port, TransportProto.tcp);
  }

  factory SocketEndpoint.fromJson(Map<String, dynamic> json) {
    return _$SocketEndpointFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$SocketEndpointToJson(this);
  }

  @override
  int get hashCode => (host, port, proto).hashCode;

  @override
  bool operator ==(Object other) {
    if (other is! SocketEndpoint) return false;
    return host == other.host && port == other.port && proto == other.proto;
  }

  @override
  String toString() {
    return "${proto.name.toUpperCase()}(${host.address}:$port)";
  }
}
