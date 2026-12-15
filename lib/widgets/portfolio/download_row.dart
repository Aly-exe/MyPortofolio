import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/project.dart';
import '../buttons/download_button.dart';

/// One app in the black downloads section: number, icon, name, blurb, the APK
/// details and the button.
class DownloadRow extends StatelessWidget {
  const DownloadRow({
    super.key,
    required this.app,
    required this.index,
    required this.isLast,
    required this.metrics,
  });

  final Project app;
  final int index;
  final bool isLast;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final String number = (index + 1).toString().padLeft(2, '0');
    final Widget meta = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text.rich(
          TextSpan(
            children: <InlineSpan>[
              const TextSpan(text: 'APK · '),
              TextSpan(
                text: app.apkSize,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          style: labelStyle(stacked ? 9.5 : 10.5, kMutedOnInk),
        ),
        const SizedBox(height: 4),
        Text.rich(
          TextSpan(
            children: <InlineSpan>[
              const TextSpan(text: 'UPLOADED '),
              TextSpan(
                text: app.apkUploaded.toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          style: labelStyle(stacked ? 9.5 : 10.5, kMutedOnInk),
        ),
      ],
    );

    final Widget body = stacked
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              SizedBox(
                width: 34,
                child: Text(number, style: displayStyle(11, kAccentSoft)),
              ),
              _AppMark(app: app, metrics: metrics),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      app.title.toUpperCase(),
                      style: displayStyle(16, Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      app.blurb,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: kBodyOnInk,
                      ),
                    ),
                    const SizedBox(height: 8),
                    meta,
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: DownloadButton(url: app.apkUrl, metrics: metrics),
                    ),
                  ],
                ),
              ),
            ],
          )
        : Row(
            children: <Widget>[
              SizedBox(
                width: 64,
                child: Text(number, style: displayStyle(13, kAccentSoft)),
              ),
              _AppMark(app: app, metrics: metrics),
              const SizedBox(width: 14),
              Expanded(
                flex: 15,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      app.title.toUpperCase(),
                      style: displayStyle(21, Colors.white),
                    ),
                    const SizedBox(height: 5),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 460),
                      child: Text(
                        app.blurb,
                        style: const TextStyle(
                          fontSize: 12.5,
                          height: 1.5,
                          color: kBodyOnInk,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              meta,
              const SizedBox(width: 24),
              DownloadButton(url: app.apkUrl, metrics: metrics),
            ],
          );

    return Container(
      padding: EdgeInsets.symmetric(vertical: stacked ? 16 : 20),
      decoration: BoxDecoration(
        border: Border(
          top: const BorderSide(color: kLineOnInk),
          bottom: isLast ? const BorderSide(color: kLineOnInk) : BorderSide.none,
        ),
      ),
      child: body,
    );
  }
}

/// The square icon. A project without an icon gets a typographic mark, never a
/// made-up icon.
class _AppMark extends StatelessWidget {
  const _AppMark({required this.app, required this.metrics});

  final Project app;
  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final double size = metrics.isStacked ? 40 : 44;
    if (app.icon.isNotEmpty) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(border: Border.all(color: kLineOnInk)),
        child: Image.asset(app.icon, fit: BoxFit.cover),
      );
    }
    return Container(
      width: size,
      height: size,
      color: kAccentSoft,
      alignment: Alignment.center,
      child: Text('?', style: displayStyle(size * 0.52, kInk)),
    );
  }
}
