import 'package:flutter/material.dart';
import 'package:memory_game/app/features/match/models/card.dart';
import 'package:memory_game/app/features/match/models/match_state.dart';
import 'package:memory_game/resources/values/fonts.dart';
import 'package:memory_game/utils/extensions.dart';


class MGBoardWidget extends StatelessWidget {
  final MatchState state;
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
        final slice = state.indicies.sublist(start, end);

        return Row(
          spacing: spacing,
          mainAxisSize: MainAxisSize.min,
          children: slice.mapIndexed((di, _) {
            final index = start+di;
            final card = state.cards[state.indicies[index]];
            final visible = state.visible.contains(index);

            return GestureDetector(
              onTap: card.isMatched ? null : () => onCardTap?.call(start + di),
              child: _buildCard(context, card, visible),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget _buildCard(BuildContext context, GameCard card, bool visible) {
    final reveal = visible || card.isMatched;

    return Container(
      height: size,
      width: size,
      decoration: card.isMatched ? null : BoxDecoration(
        border: Border.all(
          width: borderWidth,
          color: Colors.black,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        color: reveal ? Colors.white : Colors.grey,
      ),
      child: card.isMatched ? null : Center(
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