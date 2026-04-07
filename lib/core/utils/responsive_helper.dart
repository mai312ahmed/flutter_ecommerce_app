import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResponsiveHelper {
  static double width(double value, {double? min, double? max}) {
    final width = value.w;
    final effectiveMin = min ?? value * 0.7;
    final effectiveMax = max ?? value * 1.6;
    return width.clamp(effectiveMin, effectiveMax);
  }

  static double height(double value, {double? min, double? max}) {
    final height = value.h;
    final effectiveMin = min ?? value * 0.7;
    final effectiveMax = max ?? value * 1.6;
    return height.clamp(effectiveMin, effectiveMax);
  }

  static double fontSize(double value, {double? min, double? max}) {
    final fontSize = value.sp;
    final effectiveMin = min ?? value * 0.75;
    final effectiveMax = max ?? value * 1.1;
    return fontSize.clamp(effectiveMin, effectiveMax);
  }

  static EdgeInsets padding({
    double? all,
    double? horizontal,
    double? vertical,
    double? left,
    double? right,
    double? top,
    double? bottom,
    double? min,
    double? max,
  }) {
    if (all != null) {
      final value = width(all, min: min, max: max);
      return EdgeInsets.all(value);
    }

    return EdgeInsets.only(
      left: left != null
          ? width(left, min: min, max: max)
          : horizontal != null
          ? width(horizontal, min: min, max: max)
          : 0,
      right: right != null
          ? width(right, min: min, max: max)
          : horizontal != null
          ? width(horizontal, min: min, max: max)
          : 0,
      top: top != null
          ? height(top, min: min, max: max)
          : vertical != null
          ? height(vertical, min: min, max: max)
          : 0,
      bottom: bottom != null
          ? height(bottom, min: min, max: max)
          : vertical != null
          ? height(vertical, min: min, max: max)
          : 0,
    );
  }

  static double radius(double value, {double? min, double? max}) {
    return width(value, min: min, max: max);
  }

  static bool isTablet(BuildContext context) {
    return MediaQuery.of(context).size.width > 600;
  }

  static bool isLargeTablet(BuildContext context) {
    return MediaQuery.of(context).size.width > 900;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width > 1200;
  }

  static double getMaxContentWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    if (screenWidth > 1200) return 800; // Desktop
    if (screenWidth > 900) return 700; // Large tablet
    if (screenWidth > 600) return 600; // Tablet
    return screenWidth; // Mobile
  }
}
