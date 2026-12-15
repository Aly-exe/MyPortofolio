import 'package:flutter/material.dart';

import '../../../core/layout/layout_metrics.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../data/projects.dart';
import '../../../models/project.dart';
import '../../../widgets/common/page_frame.dart';
import '../../../widgets/portfolio/download_row.dart';

/// The black DIRECT INSTALL block. It is built from kProjects, so a project
/// with an apkUrl gets a row here and one without does not, and the shelf's
/// DOWNLOAD link always points at the same file.
class DownloadsSection extends StatelessWidget {
  const DownloadsSection({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final List<Project> apps = kProjects
        .where((Project project) => project.apkUrl.isNotEmpty)
        .toList();
    final String count =
        '${apps.length.toString().padLeft(2, '0')} APP${apps.length == 1 ? '' : 'S'}';
    const String warningLead = 'Direct APK files, not a store listing. ';
    const String warningBody =
        'Android will warn you about installing an app that did not come from the Play Store. Tap "More info", then "Install anyway".';
    const String hostedBody = 'Files are hosted on MediaFire.';

    return Container(
      color: kInk,
      child: PageFrame(
        metrics: metrics,
        padding: EdgeInsets.symmetric(vertical: stacked ? 30 : 44),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'DIRECT INSTALL',
                        style: labelStyle(stacked ? 9 : 10.5, kAccentSoft),
                      ),
                      SizedBox(height: stacked ? 8 : 10),
                      Text(
                        'GET THE APPS',
                        style: displayStyle(stacked ? 22 : 30, Colors.white),
                      ),
                    ],
                  ),
                ),
                Text(count, style: labelStyle(stacked ? 9 : 11, kMutedOnInk)),
              ],
            ),
            SizedBox(height: stacked ? 18 : 26),
            for (int i = 0; i < apps.length; i++)
              DownloadRow(
                app: apps[i],
                index: i,
                isLast: i == apps.length - 1,
                metrics: metrics,
              ),
            SizedBox(height: stacked ? 16 : 20),
            Container(height: 1, color: kLineOnInk),
            SizedBox(height: stacked ? 14 : 18),
            if (stacked)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _SmallPrint(
                    lead: warningLead,
                    rest: warningBody,
                    metrics: metrics,
                  ),
                  const SizedBox(height: 12),
                  _SmallPrint(lead: '', rest: hostedBody, metrics: metrics),
                ],
              )
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: _SmallPrint(
                      lead: warningLead,
                      rest: warningBody,
                      metrics: metrics,
                    ),
                  ),
                  const SizedBox(width: 26),
                  Expanded(
                    child: _SmallPrint(
                      lead: '',
                      rest: hostedBody,
                      metrics: metrics,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// The two notes under the download rows. [lead] is the bold part.
class _SmallPrint extends StatelessWidget {
  const _SmallPrint({
    required this.lead,
    required this.rest,
    required this.metrics,
  });

  final String lead;
  final String rest;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: <InlineSpan>[
          if (lead.isNotEmpty)
            TextSpan(
              text: lead,
              style: const TextStyle(
                color: kSmallPrintOnInk,
                fontWeight: FontWeight.w600,
              ),
            ),
          TextSpan(text: rest),
        ],
      ),
      style: TextStyle(
        fontSize: metrics.isStacked ? 10.5 : 11,
        height: 1.65,
        color: kMutedOnInk,
      ),
    );
  }
}
