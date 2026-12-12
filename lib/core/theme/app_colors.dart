import 'package:flutter/material.dart';

/// Design tokens from docs/DESIGN.md
class AppColors {
  AppColors._();

  // Primary
  static const Color primary = Color(0xFF006E2F);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF22C55E);
  static const Color onPrimaryContainer = Color(0xFF004B1E);
  static const Color inversePrimary = Color(0xFF4AE176);

  // Band (deep green hero)
  static const Color bandTop = Color(0xFF0B7C3C);
  static const Color bandMid = Color(0xFF006E2F);
  static const Color bandDeep = Color(0xFF07552C);
  static const Color onBand = Color(0xFFFFFFFF);
  static const Color onBandMuted = Color(0xCCFFFFFF); // 80% white
  static const Color accentMint = Color(0xFF7BE39B);
  static const Color mintTint = Color(0xFFEAF9E1); // pending-request card
  static const Color glassFill = Color(0x29FFFFFF); // 16% white
  static const Color glassBorder = Color(0x4DFFFFFF); // 30% white
  static const Color cardShadow = Color(0x1A006E2F); // 10% primary

  // Secondary
  static const Color secondary = Color(0xFF555F6F);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFD6E0F3);
  static const Color onSecondaryContainer = Color(0xFF596373);

  // Tertiary
  static const Color tertiary = Color(0xFF9D4300);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFFFF8E4D);
  static const Color onTertiaryContainer = Color(0xFF6D2D00);
  static const Color onTertiaryFixed = Color(0xFF341100);
  static const Color onTertiaryFixedVariant = Color(0xFF783200);

  // Error
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  // Surface
  static const Color background = Color(0xFFF3FCEF);
  static const Color onBackground = Color(0xFF161D16);
  static const Color surface = Color(0xFFF3FCEF);
  static const Color onSurface = Color(0xFF161D16);
  static const Color onSurfaceVariant = Color(0xFF3D4A3D);
  static const Color surfaceDim = Color(0xFFD4DDD0);
  static const Color surfaceBright = Color(0xFFF3FCEF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFEDF6EA);
  static const Color surfaceContainer = Color(0xFFE8F0E4);
  static const Color surfaceContainerHigh = Color(0xFFE2EBDE);
  static const Color surfaceContainerHighest = Color(0xFFDCE5D9);
  static const Color surfaceVariant = Color(0xFFDCE5D9);
  static const Color inverseSurface = Color(0xFF2A322A);
  static const Color inverseOnSurface = Color(0xFFEBF3E7);

  // Outline
  static const Color outline = Color(0xFF6D7B6C);
  static const Color outlineVariant = Color(0xFFBCCBB9);
}
