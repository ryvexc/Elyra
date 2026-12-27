import 'dart:math' as math;
import 'package:flutter/material.dart';

/// FigCraft mobile frames (402×874) start their first content row at
/// `y = 50` (just below the device status bar). Returns the on-screen top
/// that maps to design `y = 50`, so `designY - 50 + elyraDesignTop(context)`
/// reproduces any FigCraft y-coordinate.
double elyraDesignTop(BuildContext context) =>
    math.max(MediaQuery.paddingOf(context).top, 50.0);

/// FigCraft bottom chrome reserves a 34px home-indicator area.
double elyraDesignBottom(BuildContext context) =>
    math.max(MediaQuery.paddingOf(context).bottom, 34.0);

abstract final class ElyraBreakpoints {
  static const double tablet = 768;
  static const double desktop = 1200;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tablet;

  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= tablet && w < desktop;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktop;

  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= tablet;
}

class ElyraContentMaxWidth extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry padding;

  const ElyraContentMaxWidth({
    super.key,
    required this.child,
    this.maxWidth = 1160,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
