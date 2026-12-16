import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/posts.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/common/section_heading.dart';
import '../../../widgets/portfolio/post_list.dart';
import '../../../widgets/portfolio/writing_empty_state.dart';

/// WRITING: the empty state until kPosts has an entry, then the list.
class WritingSection extends StatelessWidget {
  const WritingSection({super.key, required this.metrics});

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
          SectionHeading(
            title: 'WRITING',
            metrics: metrics,
            trailing: '${kPosts.length.toString().padLeft(2, '0')} POSTS',
          ),
          SizedBox(height: metrics.headingGap),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: kInk, width: 2),
              color: kPaperSoft,
            ),
            padding: EdgeInsets.all(stacked ? 20 : 32),
            child: kPosts.isEmpty
                ? WritingEmptyState(metrics: metrics)
                : PostList(posts: kPosts, metrics: metrics),
          ),
        ],
      ),
    );
  }
}
