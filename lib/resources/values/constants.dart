

abstract class AppConstants {
  /// Special multicast address for host discovery via udp multicast
  static const udpMulticastAddress = "224.0.0.1";
  static const udpMulticastPort = 60006;
  static const udpPort = 60007;
  static const tcpPort = 60009;

  // Lobby host discovery
  static const discoverySecs = 30;
  static const discoveryWaitSecs = 5;
  static const discoverCount = discoverySecs / discoveryWaitSecs;

  // Request wait
  static const maxResponseDelaySecs = 8;

  // Root
  static const splashMillis = 1500;

  // Onboarding
  static const nameMinLength = 3;
  static const nameMaxLength = 8;

  // Maximum card rotation
  static const cardMaxRotation = 5;

  // card orientations for different modes
  static const easyModeShape = [0, 3, 7, 11, 14];
  static const normalModeShape = [0, 3, 7, 11, 15, 19, 22];
  static const hardModeShape = [0, 3, 7, 11, 15, 19, 23, 27, 30];

  // cards count for different modes
  static const easyModeCount = 7;
  static const normalModeCount = 11;
  static const hardModeCount = 15;

  /// Card symbols
  static const cardSymbols = [
    '🍎',
    '🍌',
    '🍇',
    '🍉',
    '🍒',
    '🥝',
    '🍍',
    '🥭',
    '🍑',
    '🍐',
    '🍋',
    '🍊',
    '🍓',
    '🫐',
    '🥥',
    '🥦',
    '🥕',
    '🌽',
    '🥔',
    '🍆',
    '🐶',
    '🐱',
    '🐭',
    '🐹',
    '🐰',
    '🦊',
    '🐻',
    '🐼',
    '🐨',
    '🦁',
  ];
}
