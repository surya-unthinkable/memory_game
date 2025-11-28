import 'package:flutter/material.dart';
import 'package:memory_game/core/constants/colors.dart';
import 'package:memory_game/core/constants/fonts.dart';
import 'package:memory_game/features/match/logic/logic.dart';
import 'package:memory_game/shared/shared.dart';

import '../models/models.dart';
import '../constants/constants.dart';


class BoardWidget extends StatelessWidget {
  final MatchController controller;

  final double size = 72;
  final double spacing = 16;
  final double fontSize = 32;
  final double borderWidth = 6;
  final double borderRadius = 12;

  const BoardWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final seq = (switch (controller.mode) {
      MatchMode.easy => [0, 3, 7, 11, 14],
      MatchMode.normal => [0, 3, 7, 11, 15, 19, 22],
      MatchMode.hard => [0, 3, 7, 11, 15, 19, 23, 27, 30],
    });

    return Column(
      spacing: spacing,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: seq.mapPairwise((start, end) {
        final cards = controller.cards.sublist(start, end);

        return Row(
          spacing: spacing,
          mainAxisSize: MainAxisSize.min,
          children: cards.mapIndexed((di, card) {
            return GestureDetector(
              onTap: card.isMatched ? null : () => controller.show(start + di),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                opacity: card.isMatched ? 0.0 : 1.0,
                child: Flipable(
                  showFront: card.isFaceUp || card.isMatched,
                  zRotation: card.zDeltaRotation,
                  yScaleFac: 0.5,
                  borderRadius: BorderRadius.circular(borderRadius),
                  shadowColor: Colors.black26,
                  duration: const Duration(milliseconds: 500),
                  offset: Offset(16, 16),
                  size:Size.square(size),
                  child: _buildCard(context, card),
                ),
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget _buildCard(BuildContext context, CardModel card) {
    final showFront = (card.isFaceUp || card.isMatched);

    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        border: Border.all(
          width: borderWidth,
          color: showFront ? AppColor.white : AppColor.neutral200,
        ),
        borderRadius: BorderRadius.circular(borderRadius),
        color: showFront ? AppColor.white : AppColor.amber400,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(64),
            offset: const Offset(4, 4),
            blurRadius: 8,
            spreadRadius: 1,
          ),
          BoxShadow(
            color: Colors.black.withAlpha(100),
            offset: const Offset(2, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: Center(
        child: Text(
          showFront ? card.front : "",
          style: TextStyle(
            fontFamily: Fonts.noto,
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}
