import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../common/clickable.dart';

/// The outlined white button used on the blue panels.
class GhostButton extends StatelessWidget {
  const GhostButton({
    super.key,
    required this.text,
    required this.onTap,
    required this.metrics,
  });

  final String text;
  final VoidCallback onTap;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Clickable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: metrics.isStacked ? 16 : 22,
          vertical: metrics.isStacked ? 12 : 15,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.white, width: 2),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: metrics.isStacked ? 10.5 : 11.5,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
