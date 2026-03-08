import 'package:flutter/material.dart';

/// App color palette - Modern Islamic minimal design
class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF0F5132);
  static const Color primaryLight = Color(0xFF1A7A4C);
  static const Color primaryDark = Color(0xFF0A3C25);
  static const Color primarySurface = Color(0xFFE8F5E9);

  // Secondary / Accent Colors
  static const Color secondary = Color(0xFFC8A951);
  static const Color secondaryLight = Color(0xFFD4BC72);
  static const Color secondaryDark = Color(0xFFB8943A);
  static const Color secondarySurface = Color(0xFFFFF8E1);

  // Background Colors
  static const Color backgroundLight = Color(0xFFFAFAFA);
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1E1E1E);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF2C2C2C);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF1A1A2E);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textTertiaryLight = Color(0xFF9CA3AF);
  static const Color textPrimaryDark = Color(0xFFF5F5F5);
  static const Color textSecondaryDark = Color(0xFFB0B0B0);
  static const Color textTertiaryDark = Color(0xFF787878);

  // Status Colors
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Prayer Colors
  static const Color fajrColor = Color(0xFF1E3A5F);
  static const Color dhuhrColor = Color(0xFFE8A317);
  static const Color asrColor = Color(0xFFE87917);
  static const Color maghribColor = Color(0xFFD4443B);
  static const Color ishaColor = Color(0xFF2C1654);
  static const Color sunriseColor = Color(0xFFF9A825);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [secondary, secondaryLight],
  );

  static const LinearGradient islamicGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0F5132), Color(0xFF1A7A4C), Color(0xFF27AE60)],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFC8A951), Color(0xFFD4BC72), Color(0xFFE8D08C)],
  );

  // Overlay
  static const Color overlayLight = Color(0x0D000000);
  static const Color overlayDark = Color(0x0DFFFFFF);

  // Divider
  static const Color dividerLight = Color(0xFFE5E7EB);
  static const Color dividerDark = Color(0xFF374151);

  // Shimmer
  static const Color shimmerBaseLight = Color(0xFFE0E0E0);
  static const Color shimmerHighlightLight = Color(0xFFF5F5F5);
  static const Color shimmerBaseDark = Color(0xFF303030);
  static const Color shimmerHighlightDark = Color(0xFF505050);
}
