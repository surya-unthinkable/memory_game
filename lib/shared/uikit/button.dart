import 'package:flutter/material.dart';

import 'package:memory_game/core/constants/constants.dart';
import 'package:memory_game/shared/uikit/tapable.dart';


class AppButton extends StatelessWidget {
  final String text;
  final double? width;
  final double? height;
  final Color? color;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? bgColor;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;
  final double verticalPadding;
  final double horizontalPadding;
  final List<BoxShadow>? boxShadows;
  final List<Shadow>? shadows;

  final VoidCallback? onTap;
  final double? minScale;
  final Curve? curve;
  final Duration? duration;

  const AppButton({
    super.key,
    required this.text,
    this.width,
    this.height,
    this.color,
    this.fontSize = 16,
    this.fontWeight = FontWeight.w700,
    this.bgColor,
    this.borderColor = AppColor.black,
    this.borderWidth = 1.0,
    this.borderRadius = 4,
    this.verticalPadding = 6.0,
    this.horizontalPadding = 8.0,
    this.boxShadows,
    this.shadows,

    this.onTap,
    this.minScale,
    this.curve,
    this.duration,
  });

  @override
  Widget build(BuildContext context) {
    return Tapable(
      onTap: onTap,
      curve: curve,
      duration: duration,
      child: Container(
        width: width,
        height: height,
        padding: EdgeInsets.symmetric(
          vertical: verticalPadding,
          horizontal: horizontalPadding,
        ),
        decoration: BoxDecoration(
          color: bgColor,
          border: Border.all(
            color: borderColor,
            width: borderWidth,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: boxShadows,
        ),
        child: Center(
          child: Text(text,
            style: TextStyle(
              fontFamily: Fonts.poppins,
              fontSize: fontSize,
              color: color,
              fontWeight: fontWeight,
              shadows: shadows,
            ),
          ),
          // child: Poppins.medium.fs(12).black.text(text),
        ),
      ),
    );
  }
}
