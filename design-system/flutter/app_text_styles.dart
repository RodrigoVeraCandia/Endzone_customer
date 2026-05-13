import 'package:flutter/material.dart';
import 'app_colors.dart';

// Fonts: Poppins (all text). Add to pubspec.yaml:
// fonts:
//   - family: Poppins
//     fonts:
//       - asset: assets/fonts/Poppins-Regular.ttf
//       - asset: assets/fonts/Poppins-Medium.ttf   weight: 500
//       - asset: assets/fonts/Poppins-SemiBold.ttf weight: 600
//       - asset: assets/fonts/Poppins-Bold.ttf     weight: 700

abstract class AppTextStyles {
  static const String _font = 'Poppins';

  // --- Font Sizes (phone) ---
  static const double _xs = 11;
  static const double _sm = 12;
  static const double _base = 14;
  static const double _md = 16;
  static const double _lg = 18;
  static const double _xl = 20;
  static const double _title = 22;
  static const double _2xl = 28;
  static const double _3xl = 34;
  static const double _4xl = 45;
  static const double _5xl = 57;

  // --- Display ---
  static const TextStyle displayLarge = TextStyle(
    fontFamily: _font,
    fontSize: _5xl,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
    height: 1.2,
  );

  static const TextStyle displayMedium = TextStyle(
    fontFamily: _font,
    fontSize: _4xl,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.25,
    height: 1.2,
  );

  static const TextStyle displaySmall = TextStyle(
    fontFamily: _font,
    fontSize: _3xl,
    fontWeight: FontWeight.w400,
    height: 1.2,
  );

  // --- Headline ---
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: _font,
    fontSize: _2xl,
    fontWeight: FontWeight.w600,
    height: 1.2,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontFamily: _font,
    fontSize: _xl,
    fontWeight: FontWeight.w500,
    height: 1.4,
  );

  // --- Title ---
  static const TextStyle titleLarge = TextStyle(
    fontFamily: _font,
    fontSize: _title,
    fontWeight: FontWeight.w600,
    height: 1.4,
  );

  static const TextStyle titleMedium = TextStyle(
    fontFamily: _font,
    fontSize: _md,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.05,
    height: 1.4,
  );

  // --- Body ---
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: _font,
    fontSize: _md,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontFamily: _font,
    fontSize: _base,
    fontWeight: FontWeight.w400,
    height: 1.4,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _font,
    fontSize: _sm,
    fontWeight: FontWeight.w400,
    height: 1.6,
  );

  // --- Label ---
  static const TextStyle labelLarge = TextStyle(
    fontFamily: _font,
    fontSize: _base,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static const TextStyle labelMedium = TextStyle(
    fontFamily: _font,
    fontSize: _sm,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );

  static const TextStyle labelSmall = TextStyle(
    fontFamily: _font,
    fontSize: _xs,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
  );

  // --- AppBar ---
  static const TextStyle appBarTitle = TextStyle(
    fontFamily: _font,
    fontSize: _xl,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
}
