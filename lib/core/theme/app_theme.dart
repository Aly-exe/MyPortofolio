import 'package:flutter/material.dart';

import 'app_colors.dart';

/// The app theme. Same as the one the single-file version built inline.
ThemeData appTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: kPaper,
    colorScheme: ColorScheme.fromSeed(seedColor: kAccent),
  );
}
