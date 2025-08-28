// frontend/lib/src/core/constants/app_colors.dart

import 'package:flutter/material.dart';

/// Application color constants for consistent theming
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF0066FF);
  static const Color primaryDark = Color(0xFF0052D4);
  static const Color primaryLight = Color(0xFF3385FF);
  static const Color primaryExtraLight = Color(0xFFE6F0FF);

  // Secondary Colors
  static const Color secondary = Color(0xFF6C47FF);
  static const Color secondaryDark = Color(0xFF5538D4);
  static const Color secondaryLight = Color(0xFF8A6CFF);
  static const Color secondaryExtraLight = Color(0xFFEFEBFF);

  // Divider Colors
  static const Color divider = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF2C2C2C);

  // Input Field Colors
  static const Color inputFill = Color(0xFFF9F9F9);
  static const Color inputFillDark = Color(0xFF1E1E1E);
  static const Color inputBorder = Color(0xFFCCCCCC);
  static const Color inputBorderDark = Color(0xFF444444);
  static const Color inputFocusedBorder = Color(0xFF0066FF);
  static const Color inputErrorBorder = Color(0xFFFF4757);

  // Disabled State Colors
  static const Color disabledBackground = Color(0xFFF2F2F2);
  static const Color disabledBackgroundDark = Color(0xFF2C2C2C);
  static const Color disabledText = Color(0xFFBDBDBD);

  // Highlight & Selection
  static const Color highlight = Color(0xFFCCE0FF);
  static const Color highlightDark = Color(0xFF2A3C5C);
  static const Color selection = Color(0xFF99CCFF);
  static const Color selectionDark = Color(0xFF1F2A40);

  // Snackbar / Toast Colors
  static const Color snackBackground = Color(0xFF323232);
  static const Color snackText = Color(0xFFFFFFFF);
  static const Color snackAction = Color(0xFFFFB800);

  // Dialog / Modal Colors
  static const Color modalBackground = Color(0xFFFFFFFF);
  static const Color modalBackgroundDark = Color(0xFF1E1E1E);

  // Loading / Skeleton
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color shimmerBaseDark = Color(0xFF2C2C2C);
  static const Color shimmerHighlightDark = Color(0xFF3A3A3A);

  // Gradient Overlays
  static const LinearGradient overlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x66000000), // semi-transparent black
      Color(0x00000000), // transparent
    ],
  );

  static const LinearGradient darkOverlayGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x99000000), // darker overlay
      Color(0x00000000),
    ],
  );
  // Accent Colors
  static const Color accent = Color(0xFFFF6B35);
  static const Color accentDark = Color(0xFFE05A2A);
  static const Color accentLight = Color(0xFFFF8C5D);
  static const Color accentExtraLight = Color(0xFFFFE8E0);

  // Neutral Colors
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Color(0x00000000);

  // Gray Scale
  static const Color gray900 = Color(0xFF1A1A1A);
  static const Color gray800 = Color(0xFF333333);
  static const Color gray700 = Color(0xFF4D4D4D);
  static const Color gray600 = Color(0xFF666666);
  static const Color gray500 = Color(0xFF808080);
  static const Color gray400 = Color(0xFF999999);
  static const Color gray300 = Color(0xFFB3B3B3);
  static const Color gray200 = Color(0xFFCCCCCC);
  static const Color gray100 = Color(0xFFE6E6E6);
  static const Color gray50 = Color(0xFFF2F2F2);

  // Semantic Colors
  static const Color success = Color(0xFF00B887);
  static const Color successDark = Color(0xFF00946C);
  static const Color successLight = Color(0xFF33C69F);
  static const Color successExtraLight = Color(0xFFE6F7F2);

  static const Color warning = Color(0xFFFFB800);
  static const Color warningDark = Color(0xFFD49300);
  static const Color warningLight = Color(0xFFFFC633);
  static const Color warningExtraLight = Color(0xFFFFF5D9);

  static const Color error = Color(0xFFFF4757);
  static const Color errorDark = Color(0xFFD43A48);
  static const Color errorLight = Color(0xFFFF6C79);
  static const Color errorExtraLight = Color(0xFFFFE6E8);

  static const Color info = Color(0xFF0066FF);
  static const Color infoDark = Color(0xFF0052D4);
  static const Color infoLight = Color(0xFF3385FF);
  static const Color infoExtraLight = Color(0xFFE6F0FF);

  // Background Colors
  static const Color background = Color(0xFFFFFFFF);
  static const Color backgroundDark = Color(0xFF0F0F0F);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1A1A1A);

  // Text Colors
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textTertiary = Color(0xFF999999);
  static const Color textDisabled = Color(0xFFB3B3B3);
  static const Color textInverse = Color(0xFFFFFFFF);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFB3B3B3);
  static const Color textTertiaryDark = Color(0xFF808080);

  // Border Colors
  static const Color border = Color(0xFFE6E6E6);
  static const Color borderDark = Color(0xFF333333);
  static const Color borderLight = Color(0xFFF2F2F2);
  static const Color borderFocus = Color(0xFF0066FF);

  // Overlay Colors
  static const Color overlayLight = Color(0x33000000);
  static const Color overlayDark = Color(0x33FFFFFF);

  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0066FF), Color(0xFF6C47FF)],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C47FF), Color(0xFFFF6B35)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF6B35), Color(0xFF00B887)],
  );

  // Shadow Colors
  static const Color shadowLight = Color(0x0D000000);
  static const Color shadowMedium = Color(0x1A000000);
  static const Color shadowDark = Color(0x33000000);

  // Get color based on brightness
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? backgroundDark
        : background;
  }

  static Color getSurfaceColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? surfaceDark
        : surface;
  }

  static Color getTextPrimaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? textPrimaryDark
        : textPrimary;
  }

  static Color getTextSecondaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? textSecondaryDark
        : textSecondary;
  }

  static Color getBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? borderDark
        : border;
  }
}