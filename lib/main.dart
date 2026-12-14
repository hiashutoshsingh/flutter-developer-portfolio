import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'data/portfolio_data.dart';
import 'home_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: PortfolioData.name,
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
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
