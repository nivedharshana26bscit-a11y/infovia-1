import 'package:flutter/widgets.dart';

/// Shared responsive layout helpers tailored for Android phones, foldables,
/// tablets, and desktop viewports.
abstract final class Responsive {
  static const double compactMax = 599;
  static const double mediumMin = 600;
  static const double railMin = 800;
  static const double expandedMin = 1100;

  static bool isCompact(double width) => width < mediumMin;
  static bool isWide(double width) => width >= railMin;
  static bool isExtended(double width) => width >= expandedMin;

  /// Horizontal screen padding that scales cleanly with viewport width.
  static EdgeInsets screenPadding(double width) {
    if (width >= expandedMin) {
      return const EdgeInsets.symmetric(horizontal: 28, vertical: 24);
    }
    if (width >= mediumMin) {
      return const EdgeInsets.symmetric(horizontal: 24, vertical: 20);
    }
    return const EdgeInsets.all(16);
  }

  /// Calculates optimal column count for responsive card grids.
  static int gridColumns(
    double width, {
    int maxColumns = 4,
    double minCardWidth = 240,
  }) {
    if (width <= 0) return 1;
    final count = (width / minCardWidth).floor();
    return count.clamp(1, maxColumns);
  }
}
