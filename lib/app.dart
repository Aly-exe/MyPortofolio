import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'screens/portfolio/portfolio_page.dart';

/// App setup and routing. The page itself lives in screens/portfolio/.
class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  static const String homeRoute = '/';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ali Sayed - Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: appTheme(),
      initialRoute: homeRoute,
      routes: <String, WidgetBuilder>{
        homeRoute: (BuildContext context) => const PortfolioPage(),
      },
    );
  }
}
