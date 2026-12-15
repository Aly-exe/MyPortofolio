import 'package:flutter/material.dart';

/// Every tappable thing on the page: pointer cursor on desktop, a tap target
/// on touch, and no ripple, because the design has none.
class Clickable extends StatelessWidget {
  const Clickable({
    super.key,
    required this.onTap,
    required this.child,
    this.onHoverEnter,
    this.onHoverExit,
  });

  final VoidCallback onTap;
  final Widget child;
  final VoidCallback? onHoverEnter;
  final VoidCallback? onHoverExit;

  @override
  Widget build(BuildContext context) {
    final VoidCallback? enter = onHoverEnter;
    final VoidCallback? exit = onHoverExit;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: enter == null ? null : (_) => enter(),
      onExit: exit == null ? null : (_) => exit(),
      child: GestureDetector(onTap: onTap, child: child),
    );
  }
}
