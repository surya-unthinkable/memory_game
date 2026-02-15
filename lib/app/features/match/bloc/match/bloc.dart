import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/repository/client/abstract.dart';
import 'package:memory_game/app/features/match/models/match_state.dart';
import 'package:memory_game/app/features/match/models/player.dart';

part 'state.dart';
part 'events.dart';


/// [GameMatchBloc] handles game state reflection in match
class GameMatchBloc extends Bloc<GameMatchEvent, GameMatchState> {

  final AbstractClientRepo _repo;

  GameMatchBloc({
    required AbstractClientRepo repo,
  })
    : _repo = repo, super(GameMatchState.initial())
  {
    on<OnRevealCardEvent>(_revealCard);
    on<OnUpdateStateEvent>(_updateState);

    _repo.addEventCallback(add);
  }

  FutureOr<void> _revealCard(OnRevealCardEvent event, Emitter<GameMatchState> emit) {
    _repo.reveal(event.index);
  }

  FutureOr<void> _updateState(OnUpdateStateEvent event, Emitter<GameMatchState> emit) {
    emit(state.copyWith(
      state: event.state,
      blue: event.blue,
      red: event.red,
      listenInput: event.listenInput,
    ));
  }
}
