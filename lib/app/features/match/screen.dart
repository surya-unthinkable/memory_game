import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/features/match/bloc/match/bloc.dart';
import 'package:memory_game/app/repository/client/abstract.dart';
import 'package:memory_game/app/features/navigation/index.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'widgets/board.dart';
import 'models/nav_data_model.dart';


class MatchScreen extends StatelessWidget {
  final MatchNavDataModel data;

  const MatchScreen({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => GameMatchBloc(repo: ctx.read<AbstractClientRepo>()),
      child: BlocBuilder<GameMatchBloc, GameMatchState>(
        buildWhen: (prev, curr) => true,
        builder: (bctx, state) {
          final winner = state.state?.winner == PlayerType.blue
            ? "blue"
            : state.state?.winner == PlayerType.red
              ? "red"
              : "none";

          return SafeArea(
            child: Scaffold(
              backgroundColor: (switch (state.state?.turn) {
                PlayerType.blue => Colors.blue[100],
                PlayerType.red => Colors.red[100],
                _ => Colors.white,
              }),
              body: Center(
                child: Column(
                  children: [
                    Text("${data.mode}"),
                    GestureDetector(
                      onTap: () => AppNavigator.goto(RoutePaths.home),
                      child: Text("Home"),
                    ),
                    if (state.state != null) ...[
                      Text("Blue: ${state.blue?.score}"),
                      Text("Red: ${state.red?.score}"),
                      Text("Gameover: ${state.state!.gameover}"),
                      if (state.state!.gameover) Text("Winner: $winner"),
                      MGBoardWidget(
                        state: state.state!,
                        onCardTap: (i) => bctx.read<GameMatchBloc>().add(OnRevealCardEvent(i)),
                      ),
                      // Text(cards ?? ""),
                      // Text(indicies ?? ""),
                    ],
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
    );
  }
}
