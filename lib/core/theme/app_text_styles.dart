import 'package:flutter/material.dart';

/// The display face. The body copy uses the default text style, as before.
const String kDisplayFont = 'ArchivoBlack';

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
