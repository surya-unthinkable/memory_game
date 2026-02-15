import 'dart:async';

import 'package:memory_game/app/features/match/bloc/match/bloc.dart';
import 'package:memory_game/app/controllers/memory_game.dart';
import 'abstract.dart';


/// [LocalClientRepo] provides implementation for offline based game
/// which requires no connection.
class LocalClientRepo extends AbstractClientRepo {

  /// [GameController] for managing and changing the game state
  final GameController controller;

  /// Subscriber to [GameController] snapshot stream
  late final StreamSubscription<MatchSnapshot> _snapshotSub;

  LocalClientRepo({
    required this.controller,
  }) {
    _snapshotSub = controller.snapshot.listen(_onRecvSnapshot);
  }

  @override
  void dispose() {
    _snapshotSub.cancel();
  }

  @override
  void addEventCallback(AddEventCallback addEvent) {
    super.addEventCallback(addEvent);
    addEvent(OnUpdateStateEvent(
      state: controller.state,
      blue: controller.blue,
      red: controller.red,
      listenInput: true, // UNUSED
    ));
  }

  @override
  void reveal(int index) {
    controller.reveal(index);
  }

  /// Receives [MatchSnapshot] and emits respective event
  void _onRecvSnapshot(MatchSnapshot event) {
    final (state, blue, red, listenInput) = event;

    addEvent(OnUpdateStateEvent(
      state: state,
      blue: blue,
      red: red,
      listenInput: listenInput, // UNUSED
    ));
  }
}