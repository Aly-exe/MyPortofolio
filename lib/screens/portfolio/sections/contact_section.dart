import 'package:flutter/material.dart';

import '../../../core/constants/site_info.dart';
import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/link_opener.dart';
import '../../../widgets/buttons/ghost_button.dart';
import '../../../widgets/buttons/solid_button.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/common/social_row.dart';

/// The blue LET'S TALK block at the bottom.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return Container(
      color: kAccent,
      child: PageFrame(
        metrics: metrics,
        padding: EdgeInsets.symmetric(vertical: stacked ? 36 : 56),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              "LET'S TALK",
              style: displayStyle(stacked ? 26 : 40, Colors.white),
            ),
            SizedBox(height: stacked ? 12 : 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Text(
                'Open to a junior Flutter role in Cairo or remote, and to freelance work. '
                'Send me the role or the idea and I will reply with what I can do.',
                style: TextStyle(
                  fontSize: stacked ? 13 : 15,
                  height: 1.55,
                  color: Colors.white.withOpacity(0.92),
                ),
              ),
            ),
            SizedBox(height: stacked ? 18 : 24),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: <Widget>[
                SolidButton(
                  text: 'EMAIL ME',
                  onTap: () => openLink('mailto:$kEmail'),
                  metrics: metrics,
                ),
                GhostButton(
                  text: 'GITHUB',
                  onTap: () => openLink(kGithub),
                  metrics: metrics,
                ),
                GhostButton(
                  text: 'LINKEDIN',
                  onTap: () => openLink(kLinkedin),
                  metrics: metrics,
                ),
                GhostButton(
                  text: 'CV',
                  onTap: () => openLink(kCv),
                  metrics: metrics,
                ),
              ],
            ),
            SizedBox(height: stacked ? 22 : 28),
            Container(
              height: 1,
              color: Colors.white.withOpacity(0.35),
            ),
            SizedBox(height: stacked ? 18 : 22),
            SocialRow(size: stacked ? 40 : 46, spacing: stacked ? 8 : 10),
            SizedBox(height: stacked ? 18 : 22),
            Text(
              '$kEmail · $kPhone · CAIRO, EGYPT',
              style: labelStyle(
                stacked ? 8.5 : 10,
                Colors.white.withOpacity(0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
