import 'package:flutter/material.dart';

abstract class HelperRes {
  static double getresponsivefont(
    BuildContext context, {
    required double size,
  }) {
    double sclabelsize = getscalablsize(context);
    double responsiveSize = sclabelsize * size;
    double minSize = size * 0.8;
    // Minimum font size (80% of original)
    double maxSize = size * 1.2;
    return responsiveSize.clamp(minSize, maxSize);
  }

  static double getscalablsize(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    if (width < 600) {
      return width / 400; // Small screen (e.g., phones)
    } else if (width < 900) {
      return width / 700; // Medium screen (e.g., tablets)
    } else {
      return width / 1000; // Large screen (e.g., desktops)
    }
  }
}
