import 'package:flutter/material.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/app/features/lobby/models/nav_data_model.dart';
import 'package:memory_game/app/shared/navigation/index.dart';


class LobbyModeSelectionDialog extends StatelessWidget {
  final VoidCallback closeDialog;

  const LobbyModeSelectionDialog({
    super.key,
    required this.closeDialog,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        GestureDetector(
          onTap: () {
            AppNavigator.goto(RoutePaths.lobby, LobbyMatchNavDataModel(
              lobbyMode: LobbyMode.create,
            ));
            closeDialog();
          },
          child: Text(LobbyMode.create.name),
        ),
        GestureDetector(
          onTap: () {
            AppNavigator.goto(RoutePaths.lobby, LobbyMatchNavDataModel(
              lobbyMode: LobbyMode.join,
            ));
            closeDialog();
          },
          child: Text(LobbyMode.join.name),
        ),
      ],
    );
  }
}
