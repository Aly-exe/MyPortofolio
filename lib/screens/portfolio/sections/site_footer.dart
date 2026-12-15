import 'package:flutter/material.dart';

import '../../../core/constants/site_info.dart';
import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/common/page_frame.dart';

/// The copyright line.
class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return PageFrame(
      metrics: metrics,
      padding: EdgeInsets.symmetric(vertical: stacked ? 16 : 22),
      child: Row(
        children: <Widget>[
          Text(
            '© 2026 $kName'.toUpperCase(),
            style: labelStyle(stacked ? 8 : 9.5, kMutedInk),
          ),
          const Spacer(),
          Text(
            'BUILT WITH FLUTTER',
            style: labelStyle(stacked ? 8 : 9.5, kMutedInk),
          ),
        ],
      ),
    );
  }
}
