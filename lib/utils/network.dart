import 'dart:io';


/// Provides suitable methods related to finding local address
abstract class LocalAddress {

  /// Fails if:
  /// * Wi-Fi OFF
  /// * Mobile data OFF
  /// * Ethernet unplugged
  /// * Airplane mode ON
  /// * No IP assigned yet (DHCP pending)
  /// * Address is link-local only and filtered
  static Future<InternetAddress?> any() async {
    return (await LocalAddress.ipv4()) ?? (await LocalAddress.ipv6());
  }

  static InternetAddress? find(List<NetworkInterface> interfaces) {
    // Look for common Wi-Fi / Hotspot interface names
    // 'wlan' = wifi, 'ap' = access point, 'swlan' = software wlan (hotspot)
    for (final interface in interfaces) {
      final name = interface.name.toLowerCase();
      if (
        name.contains('wlan')
        || name.contains('ap')
        || name.contains('hotspot')
        || name.contains('swlan')
      ) {
        if (interface.addresses.isNotEmpty) {
          return interface.addresses.first;
        }
      }
    }

    // Fallback to anything that isn't cellular or a VPN
    // 'rmnet' / 'ccmni' = cellular data, 'tun' / 'tap' = VPN
    for (final interface in interfaces) {
      final name = interface.name.toLowerCase();
      if (
        !name.contains('rmnet')
        && !name.contains('ccmni')
        && !name.contains('tun')
        && !name.contains('tap')
      ) {
        if (interface.addresses.isNotEmpty) {
          return interface.addresses.first;
        }
      }
    }

    return null;
  }

  static Future<InternetAddress?> ipv4() async {
    return LocalAddress.find(await NetworkInterface.list(
      includeLoopback: false,
      type: InternetAddressType.IPv4,
    ));
  }

  static Future<InternetAddress?> ipv6() async {
    return LocalAddress.find(await NetworkInterface.list(
      includeLoopback: false,
      type: InternetAddressType.IPv6,
    ));
  }
}

extension InternetAddressExt on InternetAddress {

  /// Provides broadcast (IPv4) or multicast (IPv6) address for given subnet mask.
  // InternetAddress getBroadcastAddress(String? subnet) {
  //   if (isIPv4) {
  //     if (subnet == null || subnet.isEmpty) return InternetAddress('255.255.255.255');
  //
  //     final ipParts = address.split('.').map(int.parse).toList();
  //     final maskParts = subnet.split('.').map(int.parse).toList();
  //
  //     final result = List<int>.generate(4, (i) {
  //       return ipParts[i] | (~maskParts[i] & 0xFF);
  //     });
  //
  //     return InternetAddress(result.join('.'));
  //   }
  //
  //   if (isIPv6) {
  //     return InternetAddress('ff02::1');
  //   }
  //
  //   throw UnsupportedError('Method only supports IPv4 & IPv6 addresses');
  // }

  bool get isIPv4 => type == InternetAddressType.IPv4;
  bool get isIPv6 => type == InternetAddressType.IPv6;
}
