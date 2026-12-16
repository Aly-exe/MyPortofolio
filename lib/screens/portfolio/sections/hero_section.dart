import 'package:flutter/material.dart';

import '../../../core/constants/site_info.dart';
import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/link_opener.dart';
import '../../../widgets/buttons/ghost_button.dart';
import '../../../widgets/buttons/solid_button.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/portfolio/photo_card.dart';

/// The blue opening block: the headline, the one-paragraph pitch, the three
/// numbers, the two buttons and the photo.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.metrics,
    required this.onSeeWork,
  });

  final LayoutMetrics metrics;
  final VoidCallback onSeeWork;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final double titleSize = metrics.heroTitleSize;

    // The three headline lines, as one block so it can shrink as a unit when
    // the column is narrower than the type (the 820-1099 band used to clip the
    // full stop off DEVELOPER. and drop it onto a line of its own).
    final Widget headline = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('FLUTTER', style: displayStyle(titleSize, Colors.white)),
        Text('DEVELOPER.', style: displayStyle(titleSize, Colors.white)),
        Text('CAIRO.', style: displayStyle(titleSize, kAccentSoft)),
      ],
    );

    final Widget left = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (stacked)
          headline
        else
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: headline,
          ),
        SizedBox(height: stacked ? 18 : 28),
        Container(height: 2, color: Colors.white.withOpacity(0.35)),
        SizedBox(height: stacked ? 16 : 24),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            'Two years building iOS and Android apps with Flutter and Dart. '
            'A football app with 500+ users, a work app for a team, and four more builds. '
            'Looking for a junior Flutter role.',
            style: TextStyle(
              fontSize: stacked ? 14 : 16.5,
              height: 1.55,
              color: Colors.white.withOpacity(0.92),
            ),
          ),
        ),
        SizedBox(height: stacked ? 24 : 32),
        Wrap(
          spacing: stacked ? 24 : 36,
          runSpacing: 14,
          children: <Widget>[
            _HeroStat(value: '2+ YRS', label: 'Freelance', metrics: metrics),
            _HeroStat(
              value: '500+',
              label: 'Users on Kora Byte',
              metrics: metrics,
            ),
            _HeroStat(value: '05', label: 'Apps built', metrics: metrics),
          ],
        ),
        SizedBox(height: stacked ? 26 : 32),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: <Widget>[
            SolidButton(
              text: 'SEE THE WORK',
              onTap: onSeeWork,
              metrics: metrics,
            ),
            GhostButton(
              text: 'EMAIL ME',
              onTap: () => openLink('mailto:$kEmail'),
              metrics: metrics,
            ),
          ],
        ),
      ],
    );

    final Widget photo = PhotoCard(metrics: metrics);

    return PageFrame(
      metrics: metrics,
      padding: EdgeInsets.only(
        top: stacked ? 26 : 44,
        bottom: stacked ? 40 : 60,
      ),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[left, const SizedBox(height: 24), photo],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(flex: 11, child: left),
                const SizedBox(width: 40),
                Expanded(flex: 9, child: photo),
              ],
            ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({
    required this.value,
    required this.label,
    required this.metrics,
  });

  final String value;
  final String label;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          value,
          style: TextStyle(
            fontFamily: kDisplayFont,
            fontSize: metrics.isStacked ? 19 : 26,
            color: Colors.white,
            height: 1,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label.toUpperCase(),
          style: labelStyle(
            metrics.isStacked ? 8.5 : 9.5,
            Colors.white.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
