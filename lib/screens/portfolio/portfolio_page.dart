import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import 'portfolio_section.dart';
import 'sections/contact_section.dart';
import 'sections/downloads_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/site_footer.dart';
import 'sections/site_header.dart';
import 'sections/stack_section.dart';
import 'sections/videos_section.dart';
import 'sections/work_section.dart';
import 'sections/writing_section.dart';

/// The whole page: one column of sections, with the layout metrics worked out
/// once per frame and handed down. The only state here is which project is
/// selected, which sleeve the pointer is over, and where to scroll.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final Map<PortfolioSection, GlobalKey> _sectionKeys =
      <PortfolioSection, GlobalKey>{
    for (final PortfolioSection section in PortfolioSection.values)
      section: GlobalKey(),
  };

  int _active = 0;
  int _hovered = -1;

  void _goTo(PortfolioSection section) {
    final BuildContext? context = _sectionKeys[section]?.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  void _select(int index) {
    setState(() => _active = index);
  }

  void _hover(int index) {
    setState(() => _hovered = index);
  }

  Widget _anchored(PortfolioSection section, Widget child) {
    return KeyedSubtree(key: _sectionKeys[section], child: child);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kPaper,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final LayoutMetrics metrics = LayoutMetrics.fromWidth(
            constraints.maxWidth,
          );
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Container(
                  color: kAccent,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      SiteHeader(metrics: metrics, onNavigate: _goTo),
                      HeroSection(
                        metrics: metrics,
                        onSeeWork: () => _goTo(PortfolioSection.work),
                      ),
                    ],
                  ),
                ),
                _anchored(
                  PortfolioSection.work,
                  WorkSection(
                    metrics: metrics,
                    activeIndex: _active,
                    hoveredIndex: _hovered,
                    onSelect: _select,
                    onHover: _hover,
                  ),
                ),
                WritingSection(metrics: metrics),
                _anchored(
                  PortfolioSection.stack,
                  StackSection(metrics: metrics),
                ),
                _anchored(
                  PortfolioSection.experience,
                  ExperienceSection(metrics: metrics),
                ),
                _anchored(
                  PortfolioSection.videos,
                  VideosSection(metrics: metrics),
                ),
                _anchored(
                  PortfolioSection.apps,
                  DownloadsSection(metrics: metrics),
                ),
                ContactSection(metrics: metrics),
                SiteFooter(metrics: metrics),
              ],
            ),
          );
        },
      ),
    );
  }
}
