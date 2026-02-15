import 'package:flutter/material.dart';
import 'package:memory_game/app/features/home/widgets/match_mode_selection_dialog.dart';
import 'package:memory_game/app/features/common/floating_dialog.dart';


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
              children: [
                GestureDetector(
                  onTap: () async => await _showMatchModeDialog(context),
                  child: Text("Play"),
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
}
