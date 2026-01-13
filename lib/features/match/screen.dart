import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:memory_game/core/router/router.dart';
import 'package:memory_game/shared/shared.dart';
import 'package:memory_game/core/constants/constants.dart';
import 'bloc/bloc.dart';
import 'models/models.dart';
import 'constants/constants.dart';


class MatchScreen extends StatefulWidget {
  final MatchMode mode;
  final PlayerType turn;

  const MatchScreen({
    super.key,
    required this.mode,
    required this.turn,
  });

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  late final math.Random random;
  late final GameBloc gameBloc;

  final double size = 72;
  final double spacing = 16;
  final double fontSize = 32;
  final double borderWidth = 6;
  final double borderRadius = 12;

  @override
  void initState() {
    super.initState();

    random = math.Random();
    gameBloc = GameBloc(
      mode: widget.mode,
      turn: widget.turn,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: BlocProvider<GameBloc>(
            create: (_) => gameBloc,
            child: BlocBuilder<GameBloc, GameState>(
              builder: (bctx, state) {
                return _bodyWidget(bctx, state);
              }
            ),
          ),
        ),
      ),
    );
  }

  Widget _bodyWidget(BuildContext context, GameState state) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.center,
          radius: 1.0,
          colors: state.gameover
            ? ((switch (state.winner) {
              PlayerType.blue => [
                AppColor.blue300.darken(0.5).desaturate(0.6),
                AppColor.blue700.darken(0.25).desaturate(0.4),
              ],
              PlayerType.red => [
                AppColor.red300.darken(0.5).desaturate(0.6),
                AppColor.red700.darken(0.25).desaturate(0.4),
              ],
              _ => [
                AppColor.rose200.darken(0.2).desaturate(0.3),
                AppColor.rose500.darken(0.1).desaturate(0.6),
              ],
            }))
            : (switch (state.turn) {
              PlayerType.blue => [
                AppColor.blue300.darken(0.5).desaturate(0.6),
                AppColor.blue700.darken(0.25).desaturate(0.4),
              ],
              PlayerType.red => [
                AppColor.red300.darken(0.5).desaturate(0.6),
                AppColor.red700.darken(0.25).desaturate(0.4),
              ],
            }),
          stops: [0.4, 1.0],
        ),
      ),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          spacing: 16,
          children: [
            Container(
              width: 120,
              height: 40,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColor.white,
                  width: 4.0,
                ),
                color: AppColor.neutral50,
                borderRadius: BorderRadius.circular(150.0),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: Text(
                      state.bluePlayer.score.toString(),
                      key: ValueKey<int>(state.bluePlayer.score),
                      style: TextStyle(
                        fontFamily: Fonts.poppins,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColor.blue600,
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    child: Text(
                      state.redPlayer.score.toString(),
                      key: ValueKey<int>(state.redPlayer.score),
                      style: TextStyle(
                        fontFamily: Fonts.poppins,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColor.red600,
                      ),
                    ),
                  ),
                ],
              )
            ),
            if (state.gameover) ...[
              const Expanded(child: SizedBox()),
              SizedBox(
                height: 150,
                child: Center(
                  child: Text(
                    (switch (state.winner) {
                      PlayerType.blue => AppString.gameoverBlueWon,
                      PlayerType.red => AppString.gameoverRedWon,
                      _ => AppString.gameoverDraw,
                    }),
                    style: TextStyle(
                      fontFamily: Fonts.bangers,
                      fontSize: 80,
                      color: AppColor.white,
                    ),
                  ),
                ),
              ),
              const Expanded(child: SizedBox()),
            ] else ...[
              Expanded(
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: _boardBuilder(
                      context: context,
                      state: state,
                    ),
                  ),
                ),
              ),
            ],
            AppButton(
              onTap: () => AppNavigator.router.go(RoutePaths.home),
              width: 140,
              height: 54,
              text: AppString.exit,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColor.white,
              bgColor: AppColor.red400,
              borderColor: AppColor.red700,
              borderWidth: 4,
              borderRadius: 20,
              horizontalPadding: 24,
              verticalPadding: 12,
              shadows: [
                Shadow(
                  color: AppColor.yellow300,
                  offset: Offset(0, 0),
                  blurRadius: 6,
                ),
                Shadow(
                  color: Colors.black54,
                  offset: Offset(3, 3),
                  blurRadius: 3,
                ),
              ],
              boxShadows: [
                BoxShadow(
                  color: AppColor.yellow900.withAlpha(127),
                  offset: const Offset(4, 4),
                  blurRadius: 4,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _boardBuilder({
    required BuildContext context,
    required GameState state,
  }) {
    final seq = (switch (state.mode) {
      MatchMode.easy => kEasyMode,
      MatchMode.normal => kNormalMode,
      MatchMode.hard => kHardMode,
    });

    return Column(
      spacing: spacing,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: seq.mapPairwise((start, end) {
        final positions = state.positions.sublist(start, end);

        return Row(
          spacing: spacing,
          mainAxisSize: MainAxisSize.min,
          children: positions.mapIndexed((offset, pos) {
            final index = start+offset;
            final card = state.cards[state.positions[index]];
            final showFace = state.visible.contains(index);

            return GestureDetector(
              onTap: () {
                if (card.isMatched || !state.allowUserInput) return;

                context.read<GameBloc>().add(PlayMoveEvent(index));
              },
              child: _cardBuilder(
                context: context,
                card: card,
                showFace: showFace,
              ),
            );
          }).toList(),
        );
      }).toList(),
    );
  }

  Widget _cardBuilder({
    required BuildContext context,
    required CardModel card,
    required bool showFace,
  }) {
    final showFront = (showFace || card.isMatched);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      opacity: card.isMatched ? 0.0 : 1.0,
      child: Flipable(
        showFront: showFace || card.isMatched,
        zRotation: card.zDeltaRotation,
        yScaleFac: 0.5,
        borderRadius: BorderRadius.circular(borderRadius),
        shadowColor: Colors.black26,
        duration: const Duration(milliseconds: 500),
        offset: Offset(16, 16),
        size: Size.square(size),
        child: Container(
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
        ),
      ),
    );
  }
}
