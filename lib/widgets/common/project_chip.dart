import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';

/// One tag under a project. A chip that mentions users or progress is filled
/// with the accent, the rest stay outlined.
class ProjectChip extends StatelessWidget {
  const ProjectChip({super.key, required this.label, required this.metrics});

  final String label;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool highlight =
        label.toLowerCase().contains('users') ||
        label.toLowerCase().contains('progress');
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: metrics.isStacked ? 9 : 11,
        vertical: metrics.isStacked ? 4 : 5,
      ),
      decoration: BoxDecoration(
        color: highlight ? kAccentSoft : null,
        border: Border.all(color: kInk, width: 2),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontSize: metrics.isStacked ? 9 : 10,
          letterSpacing: 1,
          fontWeight: FontWeight.w600,
          color: kInk,
        ),
      ),
    );
  }
}
