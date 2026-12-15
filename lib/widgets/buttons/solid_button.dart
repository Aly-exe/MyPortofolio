import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../common/clickable.dart';

/// The accent-filled button with the hard black shadow.
class SolidButton extends StatelessWidget {
  const SolidButton({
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
    final double offset = metrics.isStacked ? 4 : 6;
    return Clickable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: metrics.isStacked ? 16 : 22,
          vertical: metrics.isStacked ? 12 : 15,
        ),
        decoration: BoxDecoration(
          color: kAccentSoft,
          border: Border.all(color: kInk, width: 2),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: kInk,
              offset: Offset(offset, offset),
              blurRadius: 0,
            ),
          ],
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: metrics.isStacked ? 10.5 : 11.5,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w700,
            color: kInk,
          ),
        ),
      ),
    );
  }
}
