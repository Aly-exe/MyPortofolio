import 'package:flutter/material.dart';

import '../../core/constants/site_info.dart';
import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/link_opener.dart';
import '../common/clickable.dart';

/// The episode row in the Videos section.
class VideoCard extends StatelessWidget {
  const VideoCard({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final double circle = stacked ? 40 : 46;
    return Clickable(
      onTap: () => openLink(kVideo),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: kInk, width: 2),
        ),
        padding: EdgeInsets.all(stacked ? 14 : 18),
        child: Row(
          children: <Widget>[
            Container(
              width: circle,
              height: circle,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: kAccentSoft,
                shape: BoxShape.circle,
                border: Border.all(color: kInk, width: 2),
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: kInk,
                size: 26,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'ليه المبرمجين بيسيبوا Kotlin وSwift ويروحوا Flutter؟',
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                      fontSize: stacked ? 13 : 15,
                      height: 1.4,
                      fontWeight: FontWeight.w600,
                      color: kInk,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'EPISODE 1 · ARABIC · ON YOUTUBE',
                    style: labelStyle(stacked ? 8.5 : 9.5, kMutedInk),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Text('WATCH ↗', style: labelStyle(stacked ? 9 : 10.5, kInk)),
          ],
        ),
      ),
    );
  }
}
