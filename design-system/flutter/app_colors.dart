import 'package:flutter/material.dart';

abstract class AppColors {
  // --- Brand / Primary ---
  static const Color primary = Color(0xFF1E4A8A);
  static const Color primaryBrand = Color(0xFF123368);
  static const Color primaryDark = Color(0xFF0F1D3A);
  static const Color primaryMid = Color(0xFF274381);
  static const Color primarySky = Color(0xFFDDE8FF);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // --- Primary Container ---
  static const Color primaryContainer = Color(0xFFADC6FF);
  static const Color onPrimaryContainer = Color(0xFF001A41);

  // --- Secondary (Teal) ---
  static const Color secondary = Color(0xFF1B9AAA);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // --- Tertiary (Purple) ---
  static const Color tertiary = Color(0xFF7C3AED);
  static const Color onTertiary = Color(0xFFFFFFFF);

  // --- Status ---
  static const Color orange = Color(0xFFE58A3B);
  static const Color red = Color(0xFFBA1A1A);
  static const Color green = Color(0xFF2E7D32);
  static const Color greenActive = Color(0xFF1E9A68);
  static const Color blue = Color(0xFF0077FF);

  // --- Neutral / Grey ---
  static const Color grey = Color(0xFF6C7280);
  static const Color greyLight = Color(0xFF98A1B4);
  static const Color greyDesc = Color(0xFF5D6371);
  static const Color greyLabel = Color(0xFF5A5F70);
  static const Color greyBg = Color(0xFFE2E6F2);
  static const Color greyShade = Color(0xFFCBD3EA);

  // --- Neutral Surface ---
  static const Color background = Color(0xFFF7F8FC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceContainer = Color(0xFFECEEF4);
  static const Color surfaceHigh = Color(0xFFE1E3EA);
  static const Color outlineVariant = Color(0xFFC4C6D0);

  // --- Absolute ---
  static const Color black = Color(0xFF0F1115);
  static const Color white = Color(0xFFFFFFFF);

  // --- Dark Mode Surfaces ---
  static const Color darkSurface = Color(0xFF1C1F26);
  static const Color darkPrimary = Color(0xFFADC6FF);

  // --- Semantic Aliases ---
  static const Color brand = primaryBrand;
  static const Color action = primary;
  static const Color actionHover = Color(0xFF1A3E76);
  static const Color danger = red;
  static const Color warning = orange;
  static const Color success = greenActive;
  static const Color info = secondary;
  static const Color textPrimary = black;
  static const Color textSecondary = greyDesc;
  static const Color textHint = greyLight;
  static const Color textOnDark = white;
  static const Color textLabel = greyLabel;
  static const Color textLink = primary;
  static const Color bgPage = background;
  static const Color bgCard = surfaceContainer;
  static const Color border = outlineVariant;

  // --- Brand Gradient ---
  static const LinearGradient gradientBrand = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0F1D3A), Color(0xFF123368), Color(0xFF274381)],
  );

  static const LinearGradient gradientBrandHorizontal = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF0F1D3A), Color(0xFF123368)],
  );

  static const LinearGradient gradientBrandButton = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF0F1D3A), Color(0xFF123368)],
  );
}
