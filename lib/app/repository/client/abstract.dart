import 'package:memory_game/app/features/quick_match/bloc/match/bloc.dart';


/// Callback used by [AbstractClientRepo] to add [QuickMatchEvent] to [QuickMatchBloc]
typedef AddEventCallback<E> = void Function(E);


/// [AbstractClientRepo] provides repository abstraction for various clients
abstract class AbstractClientRepo<E> {

  /// Callback that will be used to generate [QuickMatchBloc] events
  late final AddEventCallback<E> addEvent;

  /// A callback to set [AddEventCallback]
  void addEventCallback(AddEventCallback<E> addEvent) {
    this.addEvent = addEvent;
  }

  /// Game action for revealing the card
  void reveal(int index);

  /// Cleanup
  void dispose();
}
