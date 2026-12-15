import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../data/stack_items.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/common/section_heading.dart';
import '../../../widgets/common/stack_chip.dart';

/// STACK: the tools, as outlined pills.
class StackSection extends StatelessWidget {
  const StackSection({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return PageFrame(
      metrics: metrics,
      padding: EdgeInsets.only(bottom: stacked ? 26 : 34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SectionHeading(title: 'STACK', metrics: metrics),
          SizedBox(height: stacked ? 12 : 16),
          Wrap(
            spacing: stacked ? 6 : 8,
            runSpacing: stacked ? 6 : 8,
            children: kStack.map((String item) {
              return StackChip(label: item, metrics: metrics);
            }).toList(),
          ),
        ],
      ),
    );
  }
}
