import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/controllers/game.dart';
import 'package:memory_game/app/features/quick_match/bloc/match/bloc.dart';
import 'package:memory_game/app/shared/navigation/index.dart';
import 'package:memory_game/app/features/quick_match/models/player.dart';
import 'package:memory_game/app/models/match.dart';
import 'package:memory_game/app/repository/client/index.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'widgets/board.dart';
import 'models/nav_data_model.dart';


class QuickMatchScreen extends StatelessWidget {
  final QuickMatchNavDataModel data;

  const QuickMatchScreen({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (ctx) => LocalClientRepo(
        controller: GameController(
          MatchModel.random(
            key: '',
            mode: data.mode,
            players: [
              LocalPlayer.blue(),
              LocalPlayer.red(),
            ],
            socket: null as dynamic,
            isLocal: true,
          ),
        ),
      ) as AbstractClientRepo<QuickMatchEvent>,
      dispose: (repo) => repo.dispose(),
      child: BlocProvider(
        create: (ctx) => QuickMatchBloc(repo: ctx.read<AbstractClientRepo<QuickMatchEvent>>()),
        child: BlocBuilder<QuickMatchBloc, QuickMatchState>(
          buildWhen: (prev, curr) => true,
          builder: (bctx, s) {
            final state = s.state;
            if (state == null) {
              return SafeArea(
                child: Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(color: Colors.orange),
                  ),
                ),
              );
            }

            final winner = state.winner == PlayerType.blue
              ? "blue"
              : state.winner == PlayerType.red
                ? "red"
                : "none";

            return SafeArea(
              child: Scaffold(
                backgroundColor: (switch (state.turnOf) {
                  PlayerType.blue => Colors.blue[100],
                  PlayerType.red => Colors.red[100],
                }),
                body: Center(
                  child: Column(
                    children: [
                      Text("${data.mode}"),
                      GestureDetector(
                        onTap: () => AppNavigator.goto(RoutePaths.home),
                        child: Text("Home"),
                      ),
                      Text("Blue: ${state.blue.score}"),
                      Text("Red: ${state.red.score}"),
                      Text("Gameover: ${state.gameover}"),
                      if (state.gameover) Text("Winner: $winner"),
                      MGBoardWidget(
                        state: state,
                        onCardTap: (i) => bctx.read<QuickMatchBloc>().add(OnRevealCardEvent(i)),
                      ),
                      GestureDetector(
                        onTap: () => AppNavigator.goto(RoutePaths.home),
                        child: Text("Exit"),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}
