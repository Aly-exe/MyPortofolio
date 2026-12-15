import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';

/// One outlined pill in the STACK section.
class StackChip extends StatelessWidget {
  const StackChip({super.key, required this.label, required this.metrics});

  final String label;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: metrics.isStacked ? 10 : 13,
        vertical: metrics.isStacked ? 6 : 8,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: kInk, width: 2),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: metrics.isStacked ? 10 : 11.5,
          letterSpacing: 0.4,
          fontWeight: FontWeight.w600,
          color: kInk,
        ),
      ),
    );
  }
}
