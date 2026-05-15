import 'package:flutter/material.dart';


mixin class OverlayWidgetMixin {
  OverlayEntry showFloatingWidget({
    required GlobalKey key,
    required BuildContext context,
    required List<Widget> Function(BuildContext context, Offset position) builder,
    bool ignorePointer = false,
    void Function(VoidCallback close)? onTapOutside,
    HitTestBehavior? behavior,
  }) {
    final renderBox = key.currentContext!.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = renderBox.localToGlobal(Offset.zero, ancestor: overlay);

    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (ctx) => Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              ignoring: ignorePointer,
              child: GestureDetector(
                onTap: onTapOutside == null
                  ? null
                  : () => onTapOutside.call(() => closeFloatingWidget(overlayEntry)),
                behavior: behavior ?? HitTestBehavior.translucent,
                child: const ColoredBox(color: Colors.transparent),
              ),
            ),
          ),
          ...builder.call(ctx, position),
        ],
      ),
    );

    Overlay.of(context).insert(overlayEntry);
    return overlayEntry;
  }

  void closeFloatingWidget(OverlayEntry overlayEntry) {
    if (overlayEntry.mounted) {
      overlayEntry.remove();
    }
  }
}