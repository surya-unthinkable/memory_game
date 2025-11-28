import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:memory_game/core/core.dart';
import 'package:memory_game/shared/shared.dart';

import 'widgets/widgets.dart';
import 'logic/logic.dart';
import 'constants/constants.dart';
import 'models/models.dart';


class MatchScreen extends StatefulWidget {
  final MatchMode mode;

  const MatchScreen({
    super.key,
    required this.mode,
  });

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  final random = math.Random();
  late final MatchController _controller;

  @override
  void initState() {
    super.initState();
    final cards = CardModel.generate(widget.mode);
    _controller = MatchController(
      cards: cards,
      mode: widget.mode,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: ListenableBuilder(
            listenable: _controller,
            builder: (ctx, _) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.0,
                    colors: _controller.isP1 ? [
                      AppColor.blue300.darken(0.5).desaturate(0.6),
                      AppColor.blue700.darken(0.25).desaturate(0.4),
                    ] : [
                      AppColor.red300.darken(0.5).desaturate(0.6),
                      AppColor.red700.darken(0.25).desaturate(0.4),
                    ],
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
                                _controller.p1.score.toString(),
                                key: ValueKey<int>(_controller.p1.score),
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
                                _controller.p2.score.toString(),
                                key: ValueKey<int>(_controller.p2.score),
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
                      if (_controller.gameover) ...[
                        const Expanded(child: SizedBox()),
                        SizedBox(
                          height: 150,
                          child: Center(
                            child: Text(
                              (switch (_controller.winner) {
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
                              child: BoardWidget(
                                controller: _controller,
                              ),
                            ),
                          ),
                        ),
                      ],
                      AppButton(
                        onTap: () => AppNavigator.router.go(RoutePaths.lobby),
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
          ),
        ),
      ),
    );
  }
}
