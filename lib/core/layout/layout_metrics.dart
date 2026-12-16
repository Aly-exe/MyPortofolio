import 'package:flutter/widgets.dart';

import 'app_breakpoints.dart';

/// Which of the three layouts the current width is.
enum AppLayout { phone, tablet, desktop }

/// One object holding the width, the layout and the sizes that depend on it.
/// Build it once per frame in [PortfolioPage] and pass it down, so no section
/// has to ask MediaQuery or guess a number.
class LayoutMetrics {
  const LayoutMetrics._(this.width, this.layout);

  factory LayoutMetrics.fromWidth(double width) {
    final AppLayout layout;
    if (width < AppBreakpoints.phone) {
      layout = AppLayout.phone;
    } else if (width < AppBreakpoints.tablet) {
      layout = AppLayout.tablet;
    } else {
      layout = AppLayout.desktop;
    }
    return LayoutMetrics._(width, layout);
  }

  static LayoutMetrics of(BuildContext context) {
    return LayoutMetrics.fromWidth(MediaQuery.of(context).size.width);
  }

  final double width;
  final AppLayout layout;

  bool get isPhone => layout == AppLayout.phone;
  bool get isTablet => layout == AppLayout.tablet;
  bool get isDesktop => layout == AppLayout.desktop;

  /// True while the page still runs one column: phone and small tablet.
  bool get isStacked => width < AppBreakpoints.stacked;

  /// The gutter on both sides of the content.
  double get pagePadding => isPhone ? 20 : (isTablet ? 40 : 64);

  /// Room above and below a section's content. Every section uses the same
  /// number on both sides, so the rule between two sections always has the
  /// same air above and below it and no two sections run together.
  double get sectionSpacing => isStacked ? 34 : 48;

  /// Space between a section title and the content under it.
  double get headingGap => isStacked ? 16 : 22;

  /// Vertical room inside the blue hero block.
  double get sectionGap => isStacked ? 26 : 34;

  /// The three hero headline lines.
  double get heroTitleSize =>
      isPhone ? 42 : (width < AppBreakpoints.wideHero ? 58 : 74);

  /// SELECTED WORK, WRITING, STACK, ...
  double get sectionTitleSize => isStacked ? 19 : 26;
}
