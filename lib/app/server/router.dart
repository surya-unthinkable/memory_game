import 'dart:async';

import 'package:memory_game/app/messaging/message.dart';
import 'package:memory_game/services/logging.dart';
import 'events.dart';
import 'handlers.dart';


/// Manages routing of incoming messages.
class MessageRouter {
  final Map<HandlerType, MessageHandler> handlers;
  StreamSubscription<NetworkMessage>? _sub;


  String get _tag => runtimeType.toString();

  MessageRouter({
    Map<HandlerType, MessageHandler>? handlers,
  }) : handlers = handlers ?? {};

  bool get listening => _sub != null;

  void start(Stream<NetworkMessage> stream, void Function(ServerEvent) emit) {
    _sub = stream.listen((e) => dispatch(e, emit));
  }

  void dispatch(NetworkMessage event, void Function(ServerEvent) emit) async {
    AppLogger.d('Received ${event.message.type} from ${event.endpoint}', _tag);
    final hType = event.message.type.handlerType();
    final handler = handlers[hType];

    if (handler == null) {
      AppLogger.w('No handler found for ${event.message.type}', _tag);
      return;
    }

    final result = await handler.handle(event);
    if (result != null) emit(result);
  }

  void stop() {
    _sub?.cancel();
    _sub = null;
  }

  void dispose() {
    stop();
  }
}
