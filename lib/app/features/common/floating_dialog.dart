import 'package:flutter/material.dart';

Future<T?> showFloatingDialog<T>({
  required BuildContext context,
  required Widget Function(BuildContext, VoidCallback) builder,
  EdgeInsetsGeometry padding = const EdgeInsets.all(24),
  bool barrierDismissible = true,
  Color barrierColor = Colors.black38,
  bool useSafeArea = true,
  Color backgroundColor = Colors.white,
  BorderRadiusGeometry? borderRadius,
}) {
  return showDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierColor: barrierColor,
    useSafeArea: useSafeArea,
    builder: (ctx) {
      void closeDialog() => Navigator.of(ctx).pop();

      return Center(
        child: Padding(
          padding: padding,
          child: Material(
            color: backgroundColor,
            elevation: 12,
            borderRadius: borderRadius,
            child: builder(ctx, closeDialog),
          ),
        ),
      );
    },
  );
}
