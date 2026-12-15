import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/projects.dart';
import '../../../models/project.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/common/section_heading.dart';
import '../../../widgets/portfolio/project_detail.dart';
import '../../../widgets/portfolio/shelf_sleeve.dart';

/// SELECTED WORK: the shelf of sleeves, and the detail of the one picked.
class WorkSection extends StatelessWidget {
  const WorkSection({
    super.key,
    required this.metrics,
    required this.activeIndex,
    required this.hoveredIndex,
    required this.onSelect,
    required this.onHover,
  });

  final LayoutMetrics metrics;
  final int activeIndex;
  final int hoveredIndex;
  final ValueChanged<int> onSelect;
  final ValueChanged<int> onHover;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final Project current = kProjects[activeIndex];

    return PageFrame(
      metrics: metrics,
      padding: EdgeInsets.only(
        top: stacked ? 26 : 40,
        bottom: stacked ? 26 : 34,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SectionHeading(
            title: 'SELECTED WORK',
            metrics: metrics,
            trailing:
                '${kProjects.length.toString().padLeft(2, '0')} PROJECTS',
          ),
          SizedBox(height: stacked ? 14 : 20),
          if (stacked) _ShelfStrip(
            activeIndex: activeIndex,
            hoveredIndex: hoveredIndex,
            metrics: metrics,
            onSelect: onSelect,
            onHover: onHover,
          ) else _ShelfRow(
            activeIndex: activeIndex,
            hoveredIndex: hoveredIndex,
            metrics: metrics,
            onSelect: onSelect,
            onHover: onHover,
          ),
          if (stacked)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                'SWIPE THE SHELF, TAP A PROJECT',
                style: labelStyle(9.5, kMutedInk),
              ),
            ),
          SizedBox(height: stacked ? 16 : 26),
          Container(height: 2, color: kInk),
          SizedBox(height: stacked ? 14 : 18),
          ProjectDetail(
            project: current,
            index: activeIndex,
            total: kProjects.length,
            metrics: metrics,
          ),
        ],
      ),
    );
  }
}

/// Five sleeves side by side, one per project, once there is room for them.
class _ShelfRow extends StatelessWidget {
  const _ShelfRow({
    required this.activeIndex,
    required this.hoveredIndex,
    required this.metrics,
    required this.onSelect,
    required this.onHover,
  });

  final int activeIndex;
  final int hoveredIndex;
  final LayoutMetrics metrics;
  final ValueChanged<int> onSelect;
  final ValueChanged<int> onHover;

  @override
  Widget build(BuildContext context) {
    final List<Widget> sleeves = <Widget>[];
    for (int i = 0; i < kProjects.length; i++) {
      sleeves.add(
        Expanded(
          child: ShelfSleeve(
            project: kProjects[i],
            index: i,
            isActive: i == activeIndex,
            isHovered: i == hoveredIndex,
            metrics: metrics,
            onTap: () => onSelect(i),
            onHoverEnter: () => onHover(i),
            onHoverExit: () => onHover(-1),
          ),
        ),
      );
      if (i != kProjects.length - 1) {
        sleeves.add(const SizedBox(width: 18));
      }
    }
    return Row(crossAxisAlignment: CrossAxisAlignment.end, children: sleeves);
  }
}

/// The same sleeves as a horizontal strip you swipe, for narrow screens.
class _ShelfStrip extends StatelessWidget {
  const _ShelfStrip({
    required this.activeIndex,
    required this.hoveredIndex,
    required this.metrics,
    required this.onSelect,
    required this.onHover,
  });

  final int activeIndex;
  final int hoveredIndex;
  final LayoutMetrics metrics;
  final ValueChanged<int> onSelect;
  final ValueChanged<int> onHover;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List<Widget>.generate(kProjects.length, (int i) {
          return Padding(
            padding: EdgeInsets.only(
              right: i == kProjects.length - 1 ? 0 : 10,
            ),
            child: SizedBox(
              width: 148,
              child: ShelfSleeve(
                project: kProjects[i],
                index: i,
                isActive: i == activeIndex,
                isHovered: i == hoveredIndex,
                metrics: metrics,
                onTap: () => onSelect(i),
                onHoverEnter: () => onHover(i),
                onHoverExit: () => onHover(-1),
              ),
            ),
          );
        }),
      ),
    );
  }
}
