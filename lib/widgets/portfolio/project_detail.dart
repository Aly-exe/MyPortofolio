import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/project.dart';
import '../buttons/text_link.dart';
import '../common/project_chip.dart';

/// The block under the shelf: which project is selected, what it does, and the
/// links to its code and build.
class ProjectDetail extends StatelessWidget {
  const ProjectDetail({
    super.key,
    required this.project,
    required this.index,
    required this.total,
    required this.metrics,
  });

  final Project project;
  final int index;
  final int total;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final String number = (index + 1).toString().padLeft(2, '0');
    final String count = total.toString().padLeft(2, '0');

    final Widget info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '$number / $count · ${project.title.toUpperCase()}',
          style: labelStyle(stacked ? 9.5 : 10.5, kMutedInk),
        ),
        SizedBox(height: stacked ? 6 : 8),
        Text(
          project.title.toUpperCase(),
          style: displayStyle(stacked ? 20 : 26, kInk),
        ),
        SizedBox(height: stacked ? 8 : 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            project.blurb,
            style: TextStyle(
              fontSize: stacked ? 12.5 : 13.5,
              height: 1.55,
              color: kBodyInk,
            ),
          ),
        ),
        SizedBox(height: stacked ? 12 : 16),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children: project.chips.map((String chip) {
            return ProjectChip(label: chip, metrics: metrics);
          }).toList(),
        ),
      ],
    );

    final List<Widget> links = <Widget>[
      if (project.codeUrl.isNotEmpty)
        TextLink(text: 'VIEW CODE ↗', url: project.codeUrl),
      if (project.apkUrl.isNotEmpty)
        TextLink(text: 'DOWNLOAD ↗', url: project.apkUrl),
    ];

    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          info,
          if (links.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            Wrap(spacing: 16, runSpacing: 12, children: links),
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(flex: 7, child: info),
        const SizedBox(width: 36),
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: links,
          ),
        ),
      ],
    );
  }
}
