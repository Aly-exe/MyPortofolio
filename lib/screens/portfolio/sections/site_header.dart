import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../widgets/common/clickable.dart';
import '../../../widgets/common/page_frame.dart';
import '../portfolio_section.dart';

/// The blue bar at the top: the name, the nav, the badge. The nav only fits
/// once the page is wide enough to stop stacking; on a phone the badge alone
/// stays.
class SiteHeader extends StatelessWidget {
  const SiteHeader({
    super.key,
    required this.metrics,
    required this.onNavigate,
  });

  final LayoutMetrics metrics;
  final ValueChanged<PortfolioSection> onNavigate;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return PageFrame(
      metrics: metrics,
      padding: EdgeInsets.symmetric(vertical: stacked ? 15 : 20),
      child: Row(
        children: <Widget>[
          Text(
            'ALI SAYED',
            style: TextStyle(
              fontFamily: kDisplayFont,
              fontSize: stacked ? 15 : 17,
              color: Colors.white,
              letterSpacing: 0.2,
            ),
          ),
          const Spacer(),
          if (!stacked) ...<Widget>[
            _NavItem(
              text: 'WORK',
              onTap: () => onNavigate(PortfolioSection.work),
            ),
            const SizedBox(width: 26),
            _NavItem(
              text: 'STACK',
              onTap: () => onNavigate(PortfolioSection.stack),
            ),
            const SizedBox(width: 26),
            _NavItem(
              text: 'EXPERIENCE',
              onTap: () => onNavigate(PortfolioSection.experience),
            ),
            const SizedBox(width: 26),
            _NavItem(
              text: 'VIDEOS',
              onTap: () => onNavigate(PortfolioSection.videos),
            ),
            const SizedBox(width: 26),
            _NavItem(
              text: 'APPS',
              onTap: () => onNavigate(PortfolioSection.apps),
            ),
            const SizedBox(width: 26),
          ],
          _OpenToWorkBadge(metrics: metrics),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Clickable(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11.5,
          letterSpacing: 1.5,
          fontWeight: FontWeight.w600,
          color: Colors.white.withOpacity(0.85),
        ),
      ),
    );
  }
}

class _OpenToWorkBadge extends StatelessWidget {
  const _OpenToWorkBadge({required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: stacked ? 11 : 14,
        vertical: stacked ? 6 : 7,
      ),
      decoration: BoxDecoration(
        color: kAccentSoft,
        border: Border.all(color: kInk, width: 2),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        'OPEN TO WORK',
        style: TextStyle(
          fontSize: stacked ? 9.5 : 10.5,
          letterSpacing: 1.2,
          fontWeight: FontWeight.w700,
          color: kInk,
        ),
      ),
    );
  }
}
