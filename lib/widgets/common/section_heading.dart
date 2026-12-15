import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// A section title with an optional counter on the right, e.g.
/// SELECTED WORK ... 05 PROJECTS.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.title,
    required this.metrics,
    this.trailing,
  });

  final String title;
  final LayoutMetrics metrics;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    final String? trailingText = trailing;
    // A title on its own is a plain Text, so its line box is exactly as tall as
    // the type. Only add the Row when there is a counter to sit opposite it.
    if (trailingText == null) {
      return Text(title, style: displayStyle(metrics.sectionTitleSize, kInk));
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: <Widget>[
        Text(title, style: displayStyle(metrics.sectionTitleSize, kInk)),
        const Spacer(),
        Text(
          trailingText,
          style: labelStyle(metrics.isStacked ? 9 : 11, kMutedInk),
        ),
      ],
    );
  }
}
