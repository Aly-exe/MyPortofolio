import 'package:flutter/material.dart';

import '../../core/constants/site_info.dart';
import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/link_opener.dart';
import '../common/clickable.dart';

/// The episode row in the Videos section.
///
/// The title is Arabic: it gets the bundled Arabic face, a right-to-left
/// paragraph and a taller line box, and it sits on its own line so the Arabic
/// keeps the full width of the card instead of being squeezed against WATCH.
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
        padding: EdgeInsets.all(stacked ? 16 : 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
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
            SizedBox(width: stacked ? 12 : 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Text(
                    'ليه المبرمجين بيسيبوا Kotlin وSwift ويروحوا Flutter؟',
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.left,
                    style: arabicStyle(stacked ? 16 : 19, kInk),
                  ),
                  SizedBox(height: stacked ? 10 : 8),
                  Row(
                    children: <Widget>[
                      Text(
                        'EPISODE 1 · ARABIC · ON YOUTUBE',
                        style: labelStyle(stacked ? 8.5 : 9.5, kMutedInk),
                      ),
                      const Spacer(),
                      Text(
                        'WATCH ↗',
                        style: labelStyle(stacked ? 9 : 10.5, kInk),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
