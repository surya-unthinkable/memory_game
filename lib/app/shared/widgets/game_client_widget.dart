// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:memory_game/app/controllers/memory_game.dart';
// import 'package:memory_game/app/repository/server/index.dart';
// import 'package:memory_game/app/ui/match/models/match_state.dart';
// import 'package:memory_game/app/repository/client/index.dart';
// import 'package:memory_game/app/ui/match/models/nav_data_model.dart';
// import 'package:memory_game/app/ui/lobby/models/nav_data_model.dart';
// import 'package:memory_game/resources/values/enums.dart';


// class LobbyAndMatchWrapperWidget extends StatelessWidget {
//   final Widget child;
//   final GoRouterState routerData;

//   const LobbyAndMatchWrapperWidget({
//     super.key,
//     required this.routerData,
//     required this.child,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return (switch (routerData.extra) {
//       MatchNavDataModel d => MatchWrapperWidget(data: d, child: child),
//       LobbyNavDataModel d => LobbyWrapperWidget(data: d, child: child),
//       _ =>  Container(),
//     });
//   }
// }

// class MatchWrapperWidget extends StatefulWidget {
//   final MatchNavDataModel data;
//   final Widget child;

//   const MatchWrapperWidget({
//     super.key,
//     required this.data,
//     required this.child,
//   });

//   @override
//   State<MatchWrapperWidget> createState() => _MatchWrapperWidgetState();
// }

// class _MatchWrapperWidgetState extends State<MatchWrapperWidget> {

//   @override
//   Widget build(BuildContext context) {
//     return Container();
//   }
// }


// class GameClientWidget extends StatefulWidget {
//   final Widget child;
//   final GoRouterState routerData;

//   const GameClientWidget({
//     super.key,
//     required this.routerData,
//     required this.child,
//   });

//   @override
//   State<GameClientWidget> createState() => _GameClientWidgetState();
// }

// class _GameClientWidgetState extends State<GameClientWidget> {

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return (switch (widget.routerData.extra) {
//       MatchNavDataModel m => _matchWidget(context, m),
//       LobbyNavDataModel m => _lobbyWidget(context, m),
//       _ =>  Container(),
//     });
//   }

//   Widget _matchWidget(BuildContext context, MatchNavDataModel model) {
//     return MultiRepositoryProvider(
//       providers: [
//         RepositoryProvider<AbstractGameClientRepo>(
//           create: (ctx) {
//             return LocalGameClientRepo(
//               controller: GameController(
//                 state: MatchState.random(model.mode),
//                 config: GameConfig.auto(),
//               ),
//             );
//           },
//           dispose: (repo) => repo.dispose(),
//         ),
//       ],
//       child: widget.child
//     );
//   }

//   Widget _lobbyWidget(BuildContext context, LobbyNavDataModel model) {
//     if (model.lobbyMode == LobbyMode.create) {
//       assert(model.tcpServer != null);
//       assert(model.udpServer != null);
//     }

//     return MultiRepositoryProvider(
//       providers: [
//         if (model.lobbyMode == LobbyMode.create) ...[
//           RepositoryProvider<AbstractGameServerRepo>(
//             create: (ctx) {
//               return GameServerRepo(
//                 tcp: model.tcpServer!,
//                 udp: model.udpServer!,
//               );
//             },
//             dispose: (repo) => repo.dispose(),
//           ),
//         ],
//         RepositoryProvider<AbstractGameClientRepo>(
//           create: (ctx) => (switch (model.lobbyMode) {
//             LobbyMode.create => HostGameClientRepo(
//               server: ctx.read<AbstractGameServerRepo>(),
//             ),
//             LobbyMode.join => PeerGameClientRepo(
//               tcp: model.tcpClient,
//               udp: model.udpClient,
//             )
//           }),
//           dispose: (repo) => repo.dispose(),
//         ),
//       ],
//       child: widget.child
//     );
//   }
// }

