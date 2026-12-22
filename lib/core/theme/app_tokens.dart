import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

const String kFontFamily = 'FiraSans';

/// Shared durations and curves so every animation feels the same.
abstract final class Motion {
  static const fast = Duration(milliseconds: 200);
  static const medium = Duration(milliseconds: 350);
  static const slow = Duration(milliseconds: 650);
  static const scroll = Duration(milliseconds: 900);
  static const curve = Curves.easeOutCubic;
  static const scrollCurve = Curves.easeInOutCubic;
}

abstract final class AppRadius {
  static const small = 4.0;
  static const medium = 6.0;
  static const large = 10.0;
}

abstract final class AppShadows {
  static const card = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 20,
      offset: Offset(0, 10),
      spreadRadius: -15,
    ),
  ];

  static const cardRaised = [
    BoxShadow(
      color: AppColors.shadow,
      blurRadius: 30,
      offset: Offset(0, 10),
      spreadRadius: -15,
    ),
  ];
}

/// Text styles used in more than one place.
abstract final class AppTextStyles {
  static const label = TextStyle(color: AppColors.green, fontSize: 14);

  static const meta = TextStyle(
    color: AppColors.lightSlate,
    fontSize: 14,
    letterSpacing: 0.5,
  );

  static TextStyle body({required bool mobile}) => TextStyle(
    color: AppColors.slate,
    fontSize: mobile ? 17 : 18,
    height: 1.6,
  );

  static TextStyle title({required bool mobile}) => TextStyle(
    color: AppColors.lightestSlate,
    fontSize: mobile ? 24 : 28,
    fontWeight: FontWeight.w600,
  );
}
