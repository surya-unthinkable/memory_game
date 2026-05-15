import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/app/features/lobby/models/nav_data_model.dart';
import 'package:memory_game/app/repository/client/remote_client.dart';
import 'package:memory_game/app/shared/navigation/index.dart';
import 'bloc/lobby/bloc.dart';


class LobbyScreen extends StatefulWidget {
  final LobbyMatchNavDataModel data;

  const LobbyScreen({
    super.key,
    required this.data,
  });

  @override
  State<LobbyScreen> createState() => _LobbyScreenState();
}

class _LobbyScreenState extends State<LobbyScreen> {
  late final LobbyBloc lobbyBloc;

  @override
  void initState() {
    super.initState();

    lobbyBloc = LobbyBloc(
      client: context.read<AbstractRemoteClientRepo>(),
      lobbyMode: widget.data.lobbyMode,
      matchMode: widget.data.matchMode,
    );
  }

  @override
  void dispose() {
    lobbyBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: lobbyBloc,
      child: MultiBlocListener(
        listeners: [
          BlocListener<LobbyBloc, LobbyState>(
            listenWhen: (prev, curr) => curr is LobbyExitState,
            listener: (bctx, state) => AppNavigator.goto(RoutePaths.home),
          ),
          // BlocListener<LobbyBloc, LobbyState>(
          //   listenWhen: (prev, curr) => prev is! LobbiesSearchState && curr is LobbiesSearchState,
          //   listener: (bctx, state) => _showSelectLobbyDialog(bctx),
          // ),
          // BlocListener<LobbyBloc, LobbyState>(
          //   listenWhen: (prev, curr) => prev is LobbiesSearchState && curr is! LobbiesSearchState,
          //   listener: (bctx, state) => Navigator.of(context).pop(),
          // ),
        ],
        child: BlocBuilder<LobbyBloc, LobbyState>(
          builder: (bctx, state) {

            return SafeArea(
              child: Scaffold(
                body: Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 10,
                        children: [
                          Text("LobbyMode: ${state.lobbyMode}"),
                          Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 10,
                              children: [
                                Text("You"),
                                Text("VS"),
                                if (state is LobbyJoinedState) ...[
                                  Text(
                                    state.lobbyView.players.length == 2
                                      ? state.lobbyView.players[1].name
                                      : '',
                                  ),
                                ] else ...[
                                  Text('Waiting ...'),
                                ],
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              bctx.read<LobbyBloc>().add(OnLeaveLobbyEvent());
                            },
                            child: Text("Home"),
                          ),
                        ],
                      ),
                    ),
                    if (state is LobbiesSearchState) ...[
                      Positioned.fill(
                        child: AbsorbPointer(
                          child: ColoredBox(color: Colors.black38),
                        ),
                      ),
                      Positioned.fill(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 10,
                          children: [
                            Text("Lobbies Found"),
                            ...state.lobbies.values.map((info) {
                              return GestureDetector(
                                onTap: () => debugPrint("Lobby Selected: ${info.name}"),
                                child: Text(info.name),
                              );
                            }),

                            GestureDetector(
                              onTap: () => context.read<LobbyBloc>().add(OnLeaveLobbyEvent()),
                              child: Text("Exit"),
                            ),
                          ],
                        ),
                      ),
                      if (state.joining) Align(
                        alignment: Alignment.center,
                        child: CircularProgressIndicator(color: Colors.orange),
                      ),
                    ],
                    if (state is LobbyLoadingState) ...[
                      Positioned.fill(
                        child: AbsorbPointer(
                          child: ColoredBox(color: Colors.black38),
                        ),
                      ),
                      Align(
                        alignment: Alignment.center,
                        child: CircularProgressIndicator(color: Colors.orange),
                      ),
                    ],
                    // TODO[LobbyLoadingFailedState]: show eror dialog saying turn on
                    // hotspot or connect to wifi with retry button.
                  ],
                ),
              ),
            );
          }
        ),
      ),
    );
  }
}
