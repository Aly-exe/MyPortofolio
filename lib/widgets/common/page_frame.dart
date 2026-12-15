import 'package:flutter/material.dart';

import '../../core/layout/app_breakpoints.dart';
import '../../core/layout/layout_metrics.dart';

/// Centres the content, caps its width and applies the responsive gutter.
/// Every section wraps itself in one of these, so the page edges always line
/// up whatever the window size.
class PageFrame extends StatelessWidget {
  const PageFrame({
    super.key,
    required this.metrics,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  final LayoutMetrics metrics;
  final Widget child;

  /// Extra room above and below the content, inside the gutter.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: AppBreakpoints.contentMaxWidth,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: metrics.pagePadding),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
