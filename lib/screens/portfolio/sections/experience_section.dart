import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/roles.dart';
import '../../../models/role.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/common/section_heading.dart';
import '../../../widgets/portfolio/role_row.dart';

/// EXPERIENCE & EDUCATION: a rule, then one row per role.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return PageFrame(
      metrics: metrics,
      padding: EdgeInsets.symmetric(vertical: metrics.sectionSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SectionHeading(title: 'EXPERIENCE & EDUCATION', metrics: metrics),
          SizedBox(height: metrics.headingGap),
          Container(height: 2, color: kInk),
          ...kRoles.map((Role role) {
            return RoleRow(role: role, metrics: metrics);
          }),
        ],
      ),
    );
  }
}
