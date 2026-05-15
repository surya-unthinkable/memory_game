import 'package:flutter/material.dart';
import 'package:memory_game/app/models/card.dart';
import 'package:memory_game/app/models/match.dart';
import 'package:memory_game/resources/values/fonts.dart';
import 'package:memory_game/utils/extensions.dart';


class MGBoardWidget extends StatelessWidget {
  final MatchView state;
  final void Function(int)? onCardTap;

  final double size = 72;
  final double spacing = 16;
  final double fontSize = 32;
  final double borderWidth = 6;
  final double borderRadius = 12;

  const MGBoardWidget({
    super.key,
    required this.state,
    this.onCardTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: spacing,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: state.mode.asArray().mapPairwise((start, end) {
        final slice = state.positions.sublist(start, end);

        return Row(
          spacing: spacing,
          mainAxisSize: MainAxisSize.min,
          children: slice.mapIndexed((di, _) {
            final index = start+di;
            final card = state.cards[state.positions[index]];
            final visible = state.visible.contains(index);
            final matched = state.matched.contains(index);

            return GestureDetector(
              onTap: matched ? null : () => onCardTap?.call(start + di),
              child: _buildCard(context, card, visible, matched),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget _buildCard(BuildContext context, CardView card, bool visible, bool matched) {
    final reveal = visible || matched;

    return Container(
      height: size,
      width: size,
      decoration: matched ? null : BoxDecoration(
        border: Border.all(
          width: borderWidth,
          color: Colors.black,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        color: reveal ? Colors.white : Colors.grey,
      ),
      child: matched ? null : Center(
        child: Text(
          reveal ? card.symbol : "",
          style: TextStyle(
            fontFamily: Fonts.noto,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}