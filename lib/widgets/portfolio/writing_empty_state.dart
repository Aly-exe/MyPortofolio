import 'package:flutter/material.dart';

import '../../core/constants/site_info.dart';
import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../buttons/text_link.dart';

/// What the Writing section shows while kPosts is empty.
class WritingEmptyState extends StatelessWidget {
  const WritingEmptyState({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final Widget title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('EMPTY FOR NOW', style: labelStyle(10, kMutedInk)),
        SizedBox(height: stacked ? 8 : 12),
        Text(
          'NOTHING\nPUBLISHED YET',
          style: displayStyle(stacked ? 18 : 23, kInk),
        ),
      ],
    );

    final Widget body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Text(
            "I haven't written a post yet. When there is one it will sit here with its date and a line on what it covers: "
            'Flutter internals, state management, the things I break while learning.',
            style: TextStyle(
              fontSize: stacked ? 12.5 : 13.5,
              height: 1.6,
              color: kBodyInk,
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextLink(text: 'WATCH THE FLUTTER VIDEOS MEANWHILE ↗', url: kChannel),
      ],
    );

    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[title, const SizedBox(height: 14), body],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(flex: 4, child: title),
        const SizedBox(width: 36),
        Expanded(flex: 6, child: body),
      ],
    );
  }
}
