import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/role.dart';

/// One line of Experience & Education: period on the left, the rest on the
/// right. On a phone the period sits above the text instead.
class RoleRow extends StatelessWidget {
  const RoleRow({super.key, required this.role, required this.metrics});

  final Role role;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final Widget period = Text(
      role.period.toUpperCase(),
      style: labelStyle(stacked ? 9.5 : 10.5, kMutedInk),
    );
    final Widget text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          role.title,
          style: TextStyle(
            fontSize: stacked ? 14 : 16,
            fontWeight: FontWeight.w600,
            color: kInk,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          role.place,
          style: TextStyle(fontSize: stacked ? 12 : 13, color: kMutedInk),
        ),
        const SizedBox(height: 6),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            role.detail,
            style: TextStyle(
              fontSize: stacked ? 12 : 13,
              height: 1.55,
              color: kBodyInk,
            ),
          ),
        ),
      ],
    );

    return Container(
      padding: EdgeInsets.symmetric(vertical: stacked ? 14 : 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: kHairline, width: 1)),
      ),
      child: stacked
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[period, const SizedBox(height: 8), text],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(width: 150, child: period),
                const SizedBox(width: 20),
                Expanded(child: text),
              ],
            ),
    );
  }
}
