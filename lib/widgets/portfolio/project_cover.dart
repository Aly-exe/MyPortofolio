import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/project.dart';

/// A sleeve's artwork: the project screenshot when there is one, and a
/// typographic cover when there is not (or the image fails to load).
class ProjectCover extends StatelessWidget {
  const ProjectCover({
    super.key,
    required this.project,
    required this.metrics,
  });

  final Project project;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    if (project.image.isEmpty) {
      return _TypographicCover(project: project, metrics: metrics);
    }
    return Image.asset(
      project.image,
      fit: BoxFit.cover,
      alignment: const Alignment(0, -0.3),
      errorBuilder: (BuildContext context, Object error, StackTrace? stack) {
        return _TypographicCover(project: project, metrics: metrics);
      },
    );
  }
}

class _TypographicCover extends StatelessWidget {
  const _TypographicCover({required this.project, required this.metrics});

  final Project project;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final Color background = project.butterCover ? kAccentSoft : kAccent;
    final Color ink = project.butterCover ? kInk : Colors.white;
    return Container(
      color: background,
      padding: EdgeInsets.all(stacked ? 10 : 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            project.coverLabel.toUpperCase(),
            style: TextStyle(
              fontSize: stacked ? 7.5 : 8.5,
              letterSpacing: 1.4,
              fontWeight: FontWeight.w600,
              color: ink.withOpacity(0.8),
            ),
          ),
          SizedBox(height: stacked ? 7 : 10),
          Text(
            project.title.toUpperCase(),
            style: TextStyle(
              fontFamily: kDisplayFont,
              fontSize: stacked ? 13 : 18,
              height: 1.02,
              color: ink,
            ),
          ),
          SizedBox(height: stacked ? 6 : 10),
          Text(
            project.coverNote,
            style: TextStyle(
              fontSize: stacked ? 7.5 : 9,
              height: 1.4,
              color: ink.withOpacity(0.82),
            ),
          ),
        ],
      ),
    );
  }
}
