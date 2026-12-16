import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/common/section_heading.dart';
import '../../../widgets/portfolio/video_card.dart';

/// VIDEOS: the one episode so far.
class VideosSection extends StatelessWidget {
  const VideosSection({super.key, required this.metrics});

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
          SectionHeading(title: 'VIDEOS', metrics: metrics),
          SizedBox(height: metrics.headingGap),
          VideoCard(metrics: metrics),
        ],
      ),
    );
  }
}
