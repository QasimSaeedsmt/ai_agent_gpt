import 'package:flutter/material.dart';

import '../constants/app_dimensions.dart';

enum ScreenSize {
  small(600),
  medium(900),
  large(1200),
  xlarge(1800);

  final double breakpoint;

  const ScreenSize(this.breakpoint);
}

class ResponsiveLayout extends StatelessWidget {
  final Widget Function(BuildContext, ScreenSize) builder;

  const ResponsiveLayout({super.key, required this.builder});

  static ScreenSize getScreenSize(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < ScreenSize.small.breakpoint) {
      return ScreenSize.small;
    } else if (width < ScreenSize.medium.breakpoint) {
      return ScreenSize.medium;
    } else if (width < ScreenSize.large.breakpoint) {
      return ScreenSize.large;
    } else {
      return ScreenSize.xlarge;
    }
  }

  static bool isSmallScreen(BuildContext context) {
    return getScreenSize(context) == ScreenSize.small;
  }

  static bool isMediumScreen(BuildContext context) {
    return getScreenSize(context) == ScreenSize.medium;
  }

  static bool isLargeScreen(BuildContext context) {
    return getScreenSize(context) == ScreenSize.large;
  }

  static bool isXLargeScreen(BuildContext context) {
    return getScreenSize(context) == ScreenSize.xlarge;
  }

  static bool isMobile(BuildContext context) {
    return getScreenSize(context).index <= ScreenSize.small.index;
  }

  static bool isTablet(BuildContext context) {
    final size = getScreenSize(context);
    return size == ScreenSize.medium;
  }

  static bool isDesktop(BuildContext context) {
    return getScreenSize(context).index >= ScreenSize.large.index;
  }

  static double getResponsiveValue({
    required BuildContext context,
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    final screenSize = getScreenSize(context);
    switch (screenSize) {
      case ScreenSize.small:
        return mobile;
      case ScreenSize.medium:
        return tablet;
      case ScreenSize.large:
      case ScreenSize.xlarge:
        return desktop;
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return builder(context, getScreenSize(context));
      },
    );
  }
}

class ResponsivePadding extends StatelessWidget {
  final Widget child;
  final EdgeInsets? mobilePadding;
  final EdgeInsets? tabletPadding;
  final EdgeInsets? desktopPadding;

  const ResponsivePadding({
    super.key,
    required this.child,
    this.mobilePadding,
    this.tabletPadding,
    this.desktopPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: _getPadding(context),
      child: child,
    );
  }

  EdgeInsets _getPadding(BuildContext context) {
    if (ResponsiveLayout.isMobile(context)) {
      return mobilePadding ??
          const EdgeInsets.symmetric(horizontal: AppDimensions.paddingM);
    } else if (ResponsiveLayout.isTablet(context)) {
      return tabletPadding ??
          const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL);
    } else {
      return desktopPadding ??
          const EdgeInsets.symmetric(horizontal: AppDimensions.paddingXL);
    }
  }
}

class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final int mobileColumns;
  final int tabletColumns;
  final int desktopColumns;
  final double childAspectRatio;
  final double crossAxisSpacing;
  final double mainAxisSpacing;

  const ResponsiveGrid({
    super.key,
    required this.children,
    this.mobileColumns = 1,
    this.tabletColumns = 2,
    this.desktopColumns = 4,
    this.childAspectRatio = 1.0,
    this.crossAxisSpacing = AppDimensions.paddingM,
    this.mainAxisSpacing = AppDimensions.paddingM,
  });

  @override
  Widget build(BuildContext context) {
    final columns = ResponsiveLayout.getResponsiveValue(
      context: context,
      mobile: mobileColumns.toDouble(),
      tablet: tabletColumns.toDouble(),
      desktop: desktopColumns.toDouble(),
    ).toInt();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        childAspectRatio: childAspectRatio,
        crossAxisSpacing: crossAxisSpacing,
        mainAxisSpacing: mainAxisSpacing,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}