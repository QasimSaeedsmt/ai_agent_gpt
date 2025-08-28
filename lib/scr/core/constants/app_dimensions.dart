// frontend/lib/src/core/constants/app_dimensions.dart

import 'package:flutter/animation.dart';

/// Application dimension constants for consistent spacing and sizing
class AppDimensions {

  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 36.0;

  // Spacing
  static const double spacingSmall = 8.0;
  static const double spacingMedium = 16.0;
  static const double spacingLarge = 24.0;
  // Border radius
  static const double borderRadiusSmall = 4.0;
  static const double borderRadiusMedium = 8.0; // ✅ Added
  static const double iconSizeExtraLarge = 48.0; // ✅ Added

  static const double borderRadiusLarge = 12.0;

  static const double borderRadiusXL = 20.0;
  // Button Sizes (optional defaults for width/height if used later)
  static const double buttonHeight = 48.0;
  static const double buttonWidth = 200.0;
  // Spacing
  static const double spaceZero = 0.0;
  static const double spaceXXS = 2.0;
  static const double spaceXS = 4.0;
  static const double spaceS = 8.0;
  static const double spaceM = 12.0;
  static const double spaceL = 16.0;
  static const double spaceXL = 20.0;
  static const double spaceXXL = 24.0;
  static const double spaceXXXL = 32.0;
  static const double spaceXXXXL = 40.0;
  static const double spaceXXXXXL = 48.0;
  static const double spaceXXXXXXL = 56.0;
  static const double spaceXXXXXXXL = 64.0;

  // Border Radius
  static const double borderRadiusNone = 0.0;
  static const double borderRadiusXS = 2.0;
  static const double borderRadiusS = 4.0;
  static const double borderRadiusM = 8.0;
  static const double borderRadiusL = 12.0;
  static const double borderRadiusXXL = 20.0;
  static const double borderRadiusRound = 50.0;
  static const double borderRadiusCircle = 100.0;

  // Border Width
  static const double borderWidthNone = 0.0;
  static const double borderWidthThin = 0.5;
  static const double borderWidthRegular = 1.0;
  static const double borderWidthThick = 2.0;
  static const double borderWidthXThick = 3.0;

  // Icon Sizes
  static const double iconSizeXXS = 12.0;
  static const double iconSizeXS = 16.0;
  static const double iconSizeS = 20.0;
  static const double iconSizeM = 24.0;
  static const double iconSizeL = 28.0;
  static const double iconSizeXL = 32.0;
  static const double iconSizeXXL = 40.0;
  static const double iconSizeXXXL = 48.0;

  // Button Sizes
  static const double buttonHeightXS = 28.0;
  static const double buttonHeightS = 36.0;
  static const double buttonHeightM = 44.0;
  static const double buttonHeightL = 52.0;
  static const double buttonHeightXL = 60.0;

  static const double buttonMinWidthXS = 64.0;
  static const double buttonMinWidthS = 80.0;
  static const double buttonMinWidthM = 96.0;
  static const double buttonMinWidthL = 112.0;
  static const double buttonMinWidthXL = 128.0;

  // Input Field Sizes
  static const double inputFieldHeightS = 40.0;
  static const double inputFieldHeightM = 48.0;
  static const double inputFieldHeightL = 56.0;

  // App Bar
  static const double appBarHeight = 64.0;
  static const double appBarElevation = 2.0;

  // Bottom Navigation Bar
  static const double bottomNavBarHeight = 64.0;
  static const double bottomNavBarElevation = 8.0;
  static const double bottomNavBarIconSize = 24.0;
  static const double bottomNavBarLabelFontSize = 12.0;

  // Card Sizes
  static const double cardElevation = 2.0;
  static const double cardElevationHover = 4.0;
  static const double cardBorderRadius = 12.0;
  static const double cardPadding = 16.0;

  // Dialog Sizes
  static const double dialogElevation = 8.0;
  static const double dialogBorderRadius = 16.0;
  static const double dialogWidth = 400.0;
  static const double dialogMaxWidth = 560.0;

  // Divider Sizes
  static const double dividerThickness = 1.0;
  static const double dividerThicknessThick = 2.0;
  static const double dividerIndent = 16.0;
  static const double dividerEndIndent = 16.0;

  // Avatar Sizes
  static const double avatarSizeXS = 24.0;
  static const double avatarSizeS = 32.0;
  static const double avatarSizeM = 40.0;
  static const double avatarSizeL = 48.0;
  static const double avatarSizeXL = 56.0;
  static const double avatarSizeXXL = 64.0;

  // Badge Sizes
  static const double badgeSizeXS = 16.0;
  static const double badgeSizeS = 20.0;
  static const double badgeSizeM = 24.0;
  static const double badgeSizeL = 28.0;

  // Progress Indicator Sizes
  static const double progressIndicatorSizeXS = 16.0;
  static const double progressIndicatorSizeS = 24.0;
  static const double progressIndicatorSizeM = 32.0;
  static const double progressIndicatorSizeL = 40.0;
  static const double progressIndicatorSizeXL = 48.0;

  // Tab Bar Sizes
  static const double tabBarHeight = 48.0;
  static const double tabBarIndicatorWeight = 2.0;
  static const double tabBarIndicatorPadding = 4.0;

  // List Tile Sizes
  static const double listTileHeight = 56.0;
  static const double listTileHeightDense = 48.0;
  static const double listTileLeadingWidth = 40.0;
  static const double listTileMinVerticalPadding = 8.0;

  // Chip Sizes
  static const double chipHeight = 32.0;
  static const double chipVerticalPadding = 6.0;
  static const double chipHorizontalPadding = 12.0;

  // Tooltip Sizes
  static const double tooltipMargin = 16.0;
  static const double tooltipPadding = 8.0;
  static const double tooltipVerticalOffset = 8.0;
  static const double tooltipMaxWidth = 200.0;

  // Animation Durations
  static const Duration animationDurationXS = Duration(milliseconds: 100);
  static const Duration animationDurationS = Duration(milliseconds: 200);
  static const Duration animationDurationM = Duration(milliseconds: 300);
  static const Duration animationDurationL = Duration(milliseconds: 500);
  static const Duration animationDurationXL = Duration(milliseconds: 700);

  // Animation Curves
  static const Curve animationCurveDefault = Curves.easeInOut;
  static const Curve animationCurveDecelerate = Curves.decelerate;
  static Curve animationCurveAccelerate = Curves.easeInQuint;
  static const Curve animationCurveSharp = Curves.ease;
  static const Curve animationCurveBounce = Curves.bounceOut;
  static const Curve animationCurveElastic = Curves.elasticOut;

  // Responsive Breakpoints
  static const double breakpointXS = 480.0;
  static const double breakpointS = 600.0;
  static const double breakpointM = 840.0;
  static const double breakpointL = 1024.0;
  static const double breakpointXL = 1280.0;
  static const double breakpointXXL = 1440.0;
  static const double breakpointXXXL = 1600.0;

  // Sidebar/Navigation Drawer
  static const double sidebarWidth = 240.0;
  static const double sidebarWidthExpanded = 280.0;
  static const double sidebarWidthCollapsed = 72.0;
  static const double sidebarItemHeight = 48.0;
  static const double sidebarIconSize = 24.0;

  // Content Max Widths
  static const double contentMaxWidthXS = 480.0;
  static const double contentMaxWidthS = 600.0;
  static const double contentMaxWidthM = 768.0;
  static const double contentMaxWidthL = 1024.0;
  static const double contentMaxWidthXL = 1280.0;
  static const double contentMaxWidthXXL = 1440.0;

  // Grid Layout
  static const double gridGapXS = 4.0;
  static const double gridGapS = 8.0;
  static const double gridGapM = 16.0;
  static const double gridGapL = 24.0;
  static const double gridGapXL = 32.0;

  // Aspect Ratios
  static const double aspectRatioSquare = 1.0;
  static const double aspectRatioLandscape = 16.0 / 9.0;
  static const double aspectRatioPortrait = 9.0 / 16.0;
  static const double aspectRatioWide = 21.0 / 9.0;
  static const double aspectRatioUltraWide = 32.0 / 9.0;

  // Z-index values
  static const int zIndexBottom = 0;
  static const int zIndexDefault = 1;
  static const int zIndexRaised = 10;
  static const int zIndexOverlay = 100;
  static const int zIndexModal = 1000;
  static const int zIndexToast = 2000;
  static const int zIndexTooltip = 3000;
  static const int zIndexMax = 9999;
}