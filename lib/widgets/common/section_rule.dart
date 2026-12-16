import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// The hairline that runs edge to edge between two sections, so it is obvious
/// where one section ends and the next begins. It is full width, not inside the
/// page gutter, so it reads as a break in the page rather than a border on the
/// content.
class SectionRule extends StatelessWidget {
  const SectionRule({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: kHairline);
  }
}
