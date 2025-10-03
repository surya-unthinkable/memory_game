import 'dart:math' as math;

import 'package:flutter/material.dart';


class Flipable extends StatelessWidget {
  final bool showFront;
  final double zRotation;
  final double yScaleFac;
  final Color shadowColor;
  final BorderRadiusGeometry? borderRadius;
  final Duration duration;
  final Offset offset;
  final Size size;
  final Widget child;

  const Flipable({
    super.key,
    this.showFront = true,
    this.yScaleFac = 0.5,
    this.zRotation = 0.0,
    this.shadowColor = Colors.black26,
    this.borderRadius,
    this.duration = const Duration(milliseconds: 500),
    this.offset = Offset.zero,
    required this.size,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration,
      transitionBuilder: (child, animation) {
        final rotate = Tween(begin: math.pi, end: 0.0).animate(animation);

        return AnimatedBuilder(
          animation: rotate,
          child: child,
          builder: (context, child) {
            final isUnder = (ValueKey(showFront) != child!.key);
            final value = isUnder ? math.min(rotate.value, math.pi / 2) : rotate.value;

            double rotFac = rotate.value / math.pi;
            double posFac = math.sin(rotFac * math.pi);
            double scaleX = 1.0 - math.sin(rotFac * math.pi);
            double scaleY = 1.0 + yScaleFac * math.sin(rotFac * math.pi);

            final transform = Matrix4.identity();
            transform.rotateZ(zRotation);
            transform.rotateY(value);
            transform.scale(scaleX, scaleY, 1);

            return Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  child: Transform.translate(
                    offset: Offset(posFac * offset.dx, posFac * offset.dy),
                    child: Container(
                      width: size.width,
                      height: size.height,
                      transformAlignment: Alignment.center,
                      transform: transform,
                      decoration: BoxDecoration(
                        color: shadowColor,
                        borderRadius: borderRadius,
                      ),
                    ),
                  ),
                ),
                Transform(
                  alignment: Alignment.center,
                  transform: transform,
                  child: child,
                ),
              ],
            );
          },
        );
      },
      layoutBuilder: (widget, list) => Stack(children: [widget!, ...list]),
      child: KeyedSubtree(key: ValueKey(showFront), child: child),
    );
  }

}