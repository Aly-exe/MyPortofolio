import 'package:flutter/material.dart';

/// The display face. The body copy uses the default text style, as before.
const String kDisplayFont = 'ArchivoBlack';

/// The Arabic face, bundled so web never falls back to a Latin font for an
/// Arabic run (which is what turned the video title into disconnected glyphs).
/// Also set as the theme's fallback family in app_theme.dart.
const String kArabicFont = 'Tajawal';

/// Big statements: the hero, section titles, project names, numbers.
TextStyle displayStyle(double size, Color color) {
  return TextStyle(
    fontFamily: kDisplayFont,
    fontSize: size,
    height: 0.96,
    letterSpacing: -0.4,
    color: color,
  );
}

/// The small tracked-out uppercase labels used all over the page.
TextStyle labelStyle(double size, Color color) {
  return TextStyle(
    fontSize: size,
    letterSpacing: 1.3,
    fontWeight: FontWeight.w600,
    color: color,
  );
}

/// Arabic copy. Arabic needs a taller line box than Latin at the same size,
/// otherwise the dots and the descenders crowd the line above and below.
TextStyle arabicStyle(
  double size,
  Color color, {
  FontWeight weight = FontWeight.w600,
}) {
  return TextStyle(
    fontFamily: kArabicFont,
    fontSize: size,
    height: 1.75,
    fontWeight: weight,
    color: color,
  );
}
