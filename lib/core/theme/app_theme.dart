import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_tokens.dart';

abstract final class AppTheme {
  static ThemeData dark() {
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
          borderRadius: BorderRadius.circular(AppRadius.small),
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
      ),
    );
  }
}
