import 'package:memory_game/app/features/match/bloc/match/bloc.dart';


/// Callback used by [AbstractClientRepo] to add [GameMatchEvent] to [GameMatchBloc]
typedef AddEventCallback = void Function(GameMatchEvent);


/// [AbstractClientRepo] provides repository abstraction for various clients
abstract class AbstractClientRepo {

  /// Callback that will be used to generate [GameMatchBloc] events
  late final AddEventCallback addEvent;

  /// A callback to set [AddEventCallback]
  void addEventCallback(AddEventCallback addEvent) {
    this.addEvent = addEvent;
  }

  /// Game action for revealing the card
  void reveal(int index);

  /// Cleanup
  void dispose();
}
