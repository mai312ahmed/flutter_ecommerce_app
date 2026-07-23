import 'package:flutter/material.dart';

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  final LinearGradient primaryGradient;
  final Color ratingActive;
  final Color ratingInactive;
  final Color success;
  final Color warning;
  final Color info;
  final Color shadow;
  final Color divider;

  const AppColorsExtension({
    required this.primaryGradient,
    required this.ratingActive,
    required this.ratingInactive,
    required this.success,
    required this.warning,
    required this.info,
    required this.shadow,
    required this.divider,
  });

  @override
  ThemeExtension<AppColorsExtension> copyWith({
    LinearGradient? primaryGradient,
    Color? ratingActive,
    Color? ratingInactive,
    Color? success,
    Color? warning,
    Color? info,
    Color? shadow,
    Color? divider,
  }) {
    return AppColorsExtension(
      primaryGradient: primaryGradient ?? this.primaryGradient,
      ratingActive: ratingActive ?? this.ratingActive,
      ratingInactive: ratingInactive ?? this.ratingInactive,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      shadow: shadow ?? this.shadow,
      divider: divider ?? this.divider,
    );
  }

  @override
  ThemeExtension<AppColorsExtension> lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) {
      return this;
    }
    return AppColorsExtension(
      primaryGradient: LinearGradient.lerp(primaryGradient, other.primaryGradient, t) 
          ?? primaryGradient,
      ratingActive: Color.lerp(ratingActive, other.ratingActive, t) ?? ratingActive,
      ratingInactive: Color.lerp(ratingInactive, other.ratingInactive, t) ?? ratingInactive,
      success: Color.lerp(success, other.success, t) ?? success,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      info: Color.lerp(info, other.info, t) ?? info,
      shadow: Color.lerp(shadow, other.shadow, t) ?? shadow,
      divider: Color.lerp(divider, other.divider, t) ?? divider,
    );
  }
}
