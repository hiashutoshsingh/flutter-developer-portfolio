import 'package:material_ui/material_ui.dart';

abstract final class Breakpoints {
  static const mobile = 768.0;
  static const desktop = 1080.0;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  bool get isMobile => screenWidth < Breakpoints.mobile;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;

  /// Horizontal page padding that grows with the screen.
  double get pagePadding {
    final w = screenWidth;
    if (w < Breakpoints.mobile) return 24;
    if (w < Breakpoints.desktop) return 56;
    return 120;
  }
}
