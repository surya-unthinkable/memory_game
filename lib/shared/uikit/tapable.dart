import 'package:flutter/material.dart';


class Tapable extends StatefulWidget {
  final VoidCallback? onTap;
  final double? minScale;
  final Curve? curve;
  final Duration? duration;
  final Widget child;

  const Tapable({
    super.key,
    this.onTap,
    this.minScale,
    this.curve,
    this.duration,
    required this.child,
  });

  @override
  State<Tapable> createState() => _TapableState();
}

class _TapableState extends State<Tapable> {
  double _scale = 1.0;

  void _onTapDown(_) => setState(() => _scale = widget.minScale ?? 0.9);

  void _onTapUp(_) {
    setState(() => _scale = 1.0);
    widget.onTap?.call();
  }

  void _onTapCancel() => setState(() => _scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedScale(
        scale: _scale,
        duration: widget.duration ?? const Duration(milliseconds: 100),
        curve: widget.curve ?? Curves.easeInOut,
        child: widget.child,
      ),
    );
  }
}
