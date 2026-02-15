import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/controllers/memory_game.dart';
import 'package:memory_game/app/repository/client/abstract.dart';
import 'package:memory_game/app/repository/client/local_client.dart';
import 'package:memory_game/app/features/match/models/match_state.dart';
import '../models/nav_data_model.dart';


class MatchWrapperWidget extends StatefulWidget {
  final MatchNavDataModel data;
  final Widget child;

  const MatchWrapperWidget({
    super.key,
    required this.data,
    required this.child,
  });

  @override
  State<MatchWrapperWidget> createState() => _MatchWrapperWidgetState();
}

class _MatchWrapperWidgetState extends State<MatchWrapperWidget> {

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (ctx) => LocalClientRepo(
        controller: GameController(
          state: MatchState.random(widget.data.mode),
          config: GameConfig.auto(),
        ),
      ) as AbstractClientRepo,
      dispose: (repo) => repo.dispose(),
      child: widget.child,
    );
  }
}