import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../core/theme/app_theme.dart';
import '../data/content/portfolio_content.dart';
import '../features/home/home_page.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: PortfolioContent.name,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      scrollBehavior: const _AppScrollBehavior(),
      home: const SelectionArea(child: HomePage()),
    );
  }
}

/// Lets mouse users drag horizontal lists (screenshot carousels, tabs).
class _AppScrollBehavior extends MaterialScrollBehavior {
  const _AppScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}
