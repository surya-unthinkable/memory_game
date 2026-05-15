import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/models/match.dart';
import 'package:memory_game/app/repository/client/abstract.dart';

part 'state.dart';
part 'events.dart';


/// [QuickMatchBloc] handles game state reflection in match
class QuickMatchBloc extends Bloc<QuickMatchEvent, QuickMatchState> {

  final AbstractClientRepo<QuickMatchEvent> _repo;

  QuickMatchBloc({
    required AbstractClientRepo<QuickMatchEvent> repo,
  })
    : _repo = repo,
      super(QuickMatchState.initial())
  {
    on<OnRevealCardEvent>(_revealCard);
    on<OnUpdateStateEvent>(_updateState);

    _repo.addEventCallback(add);
  }

  FutureOr<void> _revealCard(OnRevealCardEvent event, Emitter<QuickMatchState> emit) {
    _repo.reveal(event.index);
  }

  FutureOr<void> _updateState(OnUpdateStateEvent event, Emitter<QuickMatchState> emit) {
    emit(state.copyWith(
      state: event.state,
    ));
  }
}
