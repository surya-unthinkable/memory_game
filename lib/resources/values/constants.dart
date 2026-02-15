

abstract class AppConstants {
  /// Broadcast address for host discovery
  static const broadcastIP = "255.255.255.255";

  /// Game specific port number for private and public networks
  static const port = 60006;

  /// Duration for which lobby discovery will be active
  static const discoverySecs = 60;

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
