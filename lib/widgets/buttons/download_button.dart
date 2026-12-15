import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/link_opener.dart';
import '../common/clickable.dart';

/// The accent DOWNLOAD ↓ button in the apps section.
class DownloadButton extends StatelessWidget {
  const DownloadButton({
    super.key,
    required this.url,
    required this.metrics,
  });

  final String url;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final double offset = metrics.isStacked ? 4 : 5;
    return Clickable(
      onTap: () => openLink(url),
      child: Container(
        margin: const EdgeInsets.only(right: 5, bottom: 5),
        padding: EdgeInsets.symmetric(
          horizontal: metrics.isStacked ? 16 : 18,
          vertical: metrics.isStacked ? 13 : 12,
        ),
        decoration: BoxDecoration(
          color: kAccentSoft,
          border: Border.all(color: kAccentSoft, width: 2),
          boxShadow: <BoxShadow>[
            BoxShadow(color: kAccent, offset: Offset(offset, offset)),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'DOWNLOAD',
              style: TextStyle(
                fontSize: metrics.isStacked ? 10.5 : 11,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w700,
                color: kInk,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '↓',
              style: TextStyle(
                fontSize: metrics.isStacked ? 13 : 14,
                height: 1,
                color: kInk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
