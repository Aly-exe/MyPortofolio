import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// The app theme. Same as the one the single-file version built inline, plus
/// the Arabic family as the fallback, so any Arabic string on the page renders
/// in Tajawal instead of whatever font the browser happens to have.
ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: kPaper,
    colorScheme: ColorScheme.fromSeed(seedColor: kAccent),
    fontFamilyFallback: const <String>[kArabicFont],
  );
}
