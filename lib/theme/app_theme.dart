import 'package:material_ui/material_ui.dart';

/// Colour palette for the site.
abstract final class AppColors {
  static const navy = Color(0xff0a192f);
  static const lightNavy = Color(0xff112240);
  static const lightestNavy = Color(0xff233554);
  static const slate = Color(0xff8892b0);
  static const lightSlate = Color(0xffa8b2d1);
  static const lightestSlate = Color(0xffccd6f6);
  static const white = Color(0xffe6f1ff);
  static const green = Color(0xff64ffda);
  static const greenTint = Color(0x1a64ffda);
}

const String kFontFamily = 'FiraSans';

/// Shared durations / curves so every animation feels the same.
abstract final class Motion {
  static const fast = Duration(milliseconds: 200);
  static const medium = Duration(milliseconds: 350);
  static const slow = Duration(milliseconds: 650);
  static const curve = Curves.easeOutCubic;
}

/// Breakpoints.
abstract final class Breakpoints {
  static const mobile = 768.0;
  static const desktop = 1080.0;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isMobile => screenWidth < Breakpoints.mobile;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;

  /// Horizontal page padding that scales with screen width.
  double get pagePadding {
    final w = screenWidth;
    if (w < Breakpoints.mobile) return 24;
    if (w < Breakpoints.desktop) return 56;
    return 120;
  }
}

ThemeData buildTheme() {
  const base = TextStyle(fontFamily: kFontFamily, color: AppColors.slate);
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: kFontFamily,
    scaffoldBackgroundColor: AppColors.navy,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.green,
      onPrimary: AppColors.navy,
      secondary: AppColors.green,
      surface: AppColors.lightNavy,
      onSurface: AppColors.lightestSlate,
    ),
    textSelectionTheme: const TextSelectionThemeData(
      selectionColor: AppColors.lightestNavy,
      cursorColor: AppColors.green,
    ),
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.lightNavy,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.lightestNavy),
      ),
      textStyle: base.copyWith(color: AppColors.green, fontSize: 12),
    ),
    scrollbarTheme: ScrollbarThemeData(
      thumbColor: WidgetStateProperty.all(AppColors.lightestNavy),
      thickness: WidgetStateProperty.all(6),
      radius: const Radius.circular(8),
    ),
    textTheme: TextTheme(
      displayLarge: base.copyWith(
        fontWeight: FontWeight.w800,
        color: AppColors.lightestSlate,
        height: 1.1,
      ),
      displayMedium: base.copyWith(
        fontWeight: FontWeight.w800,
        color: AppColors.slate,
        height: 1.1,
      ),
      headlineMedium: base.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.lightestSlate,
      ),
      titleLarge: base.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.lightestSlate,
        fontSize: 20,
      ),
      bodyLarge: base.copyWith(fontSize: 18, height: 1.6),
      bodyMedium: base.copyWith(fontSize: 16, height: 1.6),
      labelLarge: base.copyWith(
        color: AppColors.green,
        fontSize: 14,
        letterSpacing: 0.5,
      ),
    ),
  );
}
