import 'dart:async';

import 'package:memory_game/app/features/quick_match/bloc/match/bloc.dart';
import 'package:memory_game/app/controllers/game.dart';
import 'package:memory_game/app/models/match.dart';
import 'abstract.dart';


/// [LocalClientRepo] provides implementation for offline based game
/// which requires no connection.
class LocalClientRepo extends AbstractClientRepo<QuickMatchEvent> {

  /// [GameController] for managing and changing the game state
  final GameController controller;

  /// Subscriber to [GameController] snapshot stream
  late final StreamSubscription<MatchViewModel> _snapshotSub;

  LocalClientRepo({
    required this.controller,
  }) {
    _snapshotSub = controller.snapshotStream.listen(_onRecvSnapshot);
  }

  @override
  void dispose() {
    _snapshotSub.cancel();
  }

  @override
  void addEventCallback(AddEventCallback<QuickMatchEvent> addEvent) {
    super.addEventCallback(addEvent);
    addEvent(OnUpdateStateEvent(controller.snapshot));
  }

  @override
  void reveal(int index) {
    controller.reveal(index);
  }

  /// Receives [MatchViewModel] and emits respective event
  void _onRecvSnapshot(MatchViewModel event) {
    addEvent(OnUpdateStateEvent(event));
  }
}