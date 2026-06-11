import 'package:flutter/material.dart';

abstract class HelperRes {
  static const TextStyle styleRegular16 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Color(0xFF064061),
  );
  static const TextStyle styleRegular12 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: Color(0xFFAAAAAA),
  );
  static const TextStyle styleRegular14 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: Color(0xFFAAAAAA),
  );
  static const TextStyle styleMedium16 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Color(0xFF064061),
  );
  static const TextStyle styleMedium20 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 20,
    fontWeight: FontWeight.w500,
    color: Color(0xFFFFFFFF),
  );
  static const TextStyle styleBold16 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Color(0xFF4EB7F2),
  );
  static const TextStyle styleSemiBold16 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Color(0xFF064061),
  );
  static const TextStyle styleSemiBold18 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Color(0xFF4EB7F2),
  );
  static const TextStyle styleSemiBold20 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Color(0xFF064061),
  );
  static const TextStyle styleSemiBold24 = TextStyle(
    fontFamily: 'Montserrat',
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: Color(0xFF4EB7F2),
  );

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
