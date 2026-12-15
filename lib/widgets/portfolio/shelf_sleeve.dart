import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/project.dart';
import '../common/clickable.dart';
import 'project_cover.dart';

/// One book-style sleeve on the shelf. Tapping it selects that project; on
/// desktop it lifts a little under the pointer.
class ShelfSleeve extends StatelessWidget {
  const ShelfSleeve({
    super.key,
    required this.project,
    required this.index,
    required this.isActive,
    required this.isHovered,
    required this.metrics,
    required this.onTap,
    required this.onHoverEnter,
    required this.onHoverExit,
  });

  final Project project;
  final int index;
  final bool isActive;
  final bool isHovered;
  final LayoutMetrics metrics;
  final VoidCallback onTap;
  final VoidCallback onHoverEnter;
  final VoidCallback onHoverExit;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final double lift = isActive
        ? (stacked ? 4 : 10)
        : (isHovered && !stacked ? 6 : 0);
    final double shadow = stacked ? 5 : 7;

    return Clickable(
      onTap: onTap,
      onHoverEnter: onHoverEnter,
      onHoverExit: onHoverExit,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        transform: Matrix4.translationValues(0, -lift, 0),
        decoration: BoxDecoration(
          boxShadow: isActive
              ? <BoxShadow>[
                  BoxShadow(
                    color: kAccentSoft,
                    offset: Offset(shadow, shadow),
                    blurRadius: 0,
                  ),
                ]
              : const <BoxShadow>[],
        ),
        child: AspectRatio(
          aspectRatio: 4 / 5,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: kInk, width: 2),
              color: kInk,
            ),
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                ProjectCover(project: project, metrics: metrics),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    color: kInk,
                    padding: EdgeInsets.symmetric(
                      horizontal: stacked ? 7 : 9,
                      vertical: stacked ? 6 : 8,
                    ),
                    child: Row(
                      children: <Widget>[
                        Text(
                          (index + 1).toString().padLeft(2, '0'),
                          style: TextStyle(
                            fontFamily: kDisplayFont,
                            fontSize: stacked ? 8 : 9.5,
                            color: kAccentSoft,
                          ),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            project.title.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: kDisplayFont,
                              fontSize: stacked ? 9 : 11,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
