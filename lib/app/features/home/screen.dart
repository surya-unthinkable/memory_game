import 'package:flutter/material.dart';
import 'package:memory_game/app/features/home/widgets/lobby_mode_selection_dialog.dart';
import 'package:memory_game/app/features/home/widgets/match_mode_selection_dialog.dart';
import 'package:memory_game/app/shared/widgets/floating_dialog.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 20,
              children: [
                GestureDetector(
                  onTap: () async => await _showMatchModeDialog(context),
                  child: Text("Play"),
                ),
                GestureDetector(
                  onTap: () async => await _showLobbyDialog(context),
                  child: Text("Lobby"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showMatchModeDialog(BuildContext context) async {
    await showFloatingDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx, closeDialog) {
        return ModeSelectionDialog(closeDialog: closeDialog);
      },
    );
  }

  Future<void> _showLobbyDialog(BuildContext context) async {
    await showFloatingDialog(
      context: context,
      barrierDismissible: true,
      builder: (ctx, closeDialog) {
        return LobbyModeSelectionDialog(closeDialog: closeDialog);
      },
    );
  }
}
