import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/layout/layout_metrics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// The tilted photo with its black frame, the stamp, and the two captions.
class PhotoCard extends StatelessWidget {
  const PhotoCard({super.key, required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    final double shadow = stacked ? 9 : 14;
    return Padding(
      padding: EdgeInsets.only(
        top: stacked ? 26 : 30,
        left: stacked ? 8 : 24,
        right: 20,
        bottom: 6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Transform.rotate(
                angle: 1.6 * math.pi / 180,
                child: Container(
                  padding: EdgeInsets.all(stacked ? 7 : 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: kInk, width: 3),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: kInk,
                        offset: Offset(shadow, shadow),
                        blurRadius: 0,
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/images/alybnraslan.jpg',
                    height: stacked ? 290 : 396,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.45),
                  ),
                ),
              ),
              Positioned(
                left: stacked ? -4 : -16,
                top: stacked ? -12 : -20,
                child: _OpenToWorkStamp(metrics: metrics),
              ),
            ],
          ),
          SizedBox(height: stacked ? 14 : 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                'ALI SAYED RASLAN',
                style: labelStyle(
                  stacked ? 9 : 10,
                  Colors.white.withOpacity(0.85),
                ),
              ),
              Text(
                'FLUTTER · 2+ YRS',
                style: labelStyle(
                  stacked ? 9 : 10,
                  Colors.white.withOpacity(0.85),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The round sticker stuck on the corner of the photo.
class _OpenToWorkStamp extends StatelessWidget {
  const _OpenToWorkStamp({required this.metrics});

  final LayoutMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final bool stacked = metrics.isStacked;
    return Transform.rotate(
      angle: -14 * math.pi / 180,
      child: Container(
        width: stacked ? 74 : 104,
        height: stacked ? 74 : 104,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: kAccentSoft,
          shape: BoxShape.circle,
          border: Border.all(color: kInk, width: 2),
        ),
        child: Text(
          'OPEN\nTO WORK',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: kDisplayFont,
            fontSize: stacked ? 8.5 : 11,
            height: 1.15,
            color: kInk,
          ),
        ),
      ),
    );
  }
}
