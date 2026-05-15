import 'dart:async' show Stream;
import 'dart:typed_data' show Uint8List;

import 'package:memory_game/resources/strings/tags.dart';
import 'package:memory_game/services/logging.dart';
import 'message.dart';
import 'enums.dart';
import 'protocols.dart';
import 'types/index.dart';


/// A callback type that provides [NetworkMessage] from [Stream] of [Uint8List]
typedef MessageBuilder = HasEncodableMessage Function(Uint8List);


/// Registery storing [MessageBuilder]s
class MessageRegistery {
  static const _tag = LogTags.registery;

  MessageRegistery._();

  static final Map<MessageType, MessageBuilder> _messages = {};

  static void register(MessageType type, MessageBuilder builder) {
    assert(!_messages.containsKey(type), "$type already registered");
    _messages[type] = builder;
    AppLogger.i('Registered builder for $type', _tag);
  }

  static MessageBuilder? builder(MessageType type) {
    return _messages[type];
  }

  static void init() {
    SearchLobbyMessage.register();
    LobbyInfoMessage.register();
    JoinLobbyMessage.register();
    ExitLobbyMessage.register();
  }
}
