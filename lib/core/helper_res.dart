import 'dart:ui';

import 'package:flutter/material.dart';

abstract class HelperRes {
  static TextStyle styleRegular16(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 16),
      fontWeight: FontWeight.w400,
      color: Color(0xFF064061),
    );
  }

  static TextStyle styleRegular12(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 12),
      fontWeight: FontWeight.w400,
      color: Color(0xFFAAAAAA),
    );
  }

  static TextStyle styleRegular14(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 14),
      fontWeight: FontWeight.w400,
      color: Color(0xFFAAAAAA),
    );
  }

  static TextStyle styleMedium16(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 16),
      fontWeight: FontWeight.w500,
      color: Color(0xFF064061),
    );
  }

  static TextStyle styleMedium20(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 20),
      fontWeight: FontWeight.w500,
      color: Color(0xFFFFFFFF),
    );
  }

  static TextStyle styleBold16(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 16),
      fontWeight: FontWeight.w700,
      color: Color(0xFF4EB7F2),
    );
  }

  static TextStyle styleSemiBold16(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 16),
      fontWeight: FontWeight.w600,
      color: Color(0xFF064061),
    );
  }

  static TextStyle styleSemiBold18(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 18),
      fontWeight: FontWeight.w600,
      color: Color(0xFF4EB7F2),
    );
  }

  static TextStyle styleSemiBold20(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 20),
      fontWeight: FontWeight.w600,
      color: Color(0xFF064061),
    );
  }

  static TextStyle styleSemiBold24(context) {
    return TextStyle(
      fontFamily: 'Montserrat',
      fontSize: getresponsivefont(context, size: 24),
      fontWeight: FontWeight.w600,
      color: Color(0xFF4EB7F2),
    );
  }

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
      return width / 1536; // Large screen (e.g., desktops)
    }
  }
}


// responsive font size calculation based on device width 
//without using context and  MediaQuery, using PlatformDispatcher to get the physical size and device pixel ratio of the device.
//  var dispatcher= PlatformDispatcher.instance;
//     var physicalSize = dispatcher.views.first.physicalSize;
//     var devicePixelRatio = dispatcher.views.first.devicePixelRatio;
//     double w = physicalSize.width / devicePixelRatio;