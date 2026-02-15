import 'package:flutter/material.dart';
import 'package:memory_game/resources/values/enums.dart';
import 'package:memory_game/app/features/match/models/nav_data_model.dart';
import 'package:memory_game/app/features/navigation/index.dart';


class ModeSelectionDialog extends StatelessWidget {
  final VoidCallback closeDialog;

  const ModeSelectionDialog({
    super.key,
    required this.closeDialog,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: MatchMode.values.map((mode) {
        return  GestureDetector(
          onTap: () {
            final data = MatchNavDataModel(mode: mode);
            AppNavigator.goto(RoutePaths.match, data);
            closeDialog.call();
          },
          child: Text(mode.name),
        );
      }).toList(),
    );
  }
}
