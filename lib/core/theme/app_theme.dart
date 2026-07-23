import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_colors_extension.dart';
import 'app_text_styles.dart';

import '../utils/responsive_helper.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme(String lang) => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    extensions: const [
      AppColorsExtension(
        primaryGradient: AppColors.primaryGradient,
        ratingActive: AppColors.ratingActive,
        ratingInactive: AppColors.ratingInactive,
        success: AppColors.success,
        warning: AppColors.warning,
        info: AppColors.info,
        shadow: AppColors.shadow,
        divider: AppColors.divider,
      ),
    ],

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryPurple,
      secondary: AppColors.secondaryBlue,
      error: AppColors.error,
      surface: AppColors.surfaceColor,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.textPrimary,
      onError: Colors.white,
    ),

    primaryColor: AppColors.primaryPurple,

    scaffoldBackgroundColor: AppColors.backgroundColor,

    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.backgroundColor,
      surfaceTintColor: AppColors.backgroundColor,
      foregroundColor: AppColors.textPrimary,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      titleTextStyle: AppTextStyles.headingMedium(lang),
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: ResponsiveHelper.padding(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        ),
        textStyle: AppTextStyles.button(lang),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: ResponsiveHelper.padding(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(8)),
        ),
        textStyle: AppTextStyles.button(lang),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: ResponsiveHelper.padding(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        ),
        side: const BorderSide(color: AppColors.primaryPurple, width: 2),
        textStyle: AppTextStyles.button(lang),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surfaceColor,
      contentPadding: ResponsiveHelper.padding(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: const BorderSide(color: AppColors.primaryPurple, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      hintStyle: AppTextStyles.bodyMedium(
        lang,
      ).copyWith(color: AppColors.textHint),
    ),

    iconTheme: IconThemeData(
      color: AppColors.textPrimary,
      size: ResponsiveHelper.radius(24),
    ),

    dividerTheme: const DividerThemeData(
      color: AppColors.divider,
      thickness: 1,
      space: 1,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.cardColor,
      elevation: 8,
      selectedItemColor: AppColors.primaryPurple,
      unselectedItemColor: AppColors.textSecondary,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryPurple,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: AppColors.surfaceColor,
      selectedColor: AppColors.primaryPurple,
      labelStyle: AppTextStyles.labelMedium(lang),
      padding: ResponsiveHelper.padding(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
      ),
    ),

    bottomAppBarTheme: const BottomAppBarThemeData(
      color: AppColors.cardColor,
      elevation: 0,
    ),

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.cardColor,
      surfaceTintColor: AppColors.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ResponsiveHelper.radius(20)),
        ),
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.textPrimary,
      contentTextStyle: AppTextStyles.bodyMedium(
        lang,
      ).copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(8)),
      ),
    ),

    textTheme: TextTheme(
      displayLarge: AppTextStyles.displayLarge(lang),
      displayMedium: AppTextStyles.displayMedium(lang),
      displaySmall: AppTextStyles.displaySmall(lang),
      headlineLarge: AppTextStyles.headingLarge(lang),
      headlineMedium: AppTextStyles.headingMedium(lang),
      headlineSmall: AppTextStyles.headingSmall(lang),
      titleLarge: AppTextStyles.titleLarge(lang),
      titleMedium: AppTextStyles.titleMedium(lang),
      titleSmall: AppTextStyles.titleSmall(lang),
      bodyLarge: AppTextStyles.bodyLarge(lang),
      bodyMedium: AppTextStyles.bodyMedium(lang),
      bodySmall: AppTextStyles.bodySmall(lang),
      labelLarge: AppTextStyles.labelLarge(lang),
      labelMedium: AppTextStyles.labelMedium(lang),
      labelSmall: AppTextStyles.labelSmall(lang),
    ),
  );

  static ThemeData darkTheme(String lang) => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    extensions: const [
      AppColorsExtension(
        primaryGradient: AppColors.primaryGradient,
        ratingActive: AppColors.ratingActive,
        ratingInactive: AppColors.ratingInactive,
        success: AppColors.success,
        warning: AppColors.warning,
        info: AppColors.info,
        shadow: Colors.black38,
        divider: AppColors.darkCard,
      ),
    ],

    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryPurple,
      secondary: AppColors.secondaryBlue,
      error: AppColors.error,
      surface: AppColors.darkSurface,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: Colors.white,
      onError: Colors.white,
    ),

    primaryColor: AppColors.primaryPurple,

    scaffoldBackgroundColor: AppColors.darkBackground,
    cardColor: AppColors.darkCard,

    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: AppColors.darkBackground,
      surfaceTintColor: AppColors.darkBackground,
      foregroundColor: Colors.white,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: AppTextStyles.headingMedium(
        lang,
      ).copyWith(color: Colors.white),
      centerTitle: true,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: ResponsiveHelper.padding(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        ),
        textStyle: AppTextStyles.button(lang),
        foregroundColor: Colors.white,
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: ResponsiveHelper.padding(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(8)),
        ),
        textStyle: AppTextStyles.button(lang),
        foregroundColor: AppColors.primaryPurple,
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: ResponsiveHelper.padding(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        ),
        side: const BorderSide(color: AppColors.primaryPurple, width: 2),
        textStyle: AppTextStyles.button(lang),
        foregroundColor: Colors.white,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurface,
      contentPadding: ResponsiveHelper.padding(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: const BorderSide(color: AppColors.primaryPurple, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        borderSide: const BorderSide(color: AppColors.error, width: 2),
      ),
      hintStyle: AppTextStyles.bodyMedium(
        lang,
      ).copyWith(color: AppColors.textSecondary),
    ),

    iconTheme: IconThemeData(
      color: Colors.white,
      size: ResponsiveHelper.radius(24),
    ),

    dividerTheme: const DividerThemeData(
      color: AppColors.darkCard,
      thickness: 1,
      space: 1,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.darkCard,
      elevation: 8,
      selectedItemColor: AppColors.primaryPurple,
      unselectedItemColor: Colors.grey,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryPurple,
      foregroundColor: Colors.white,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    chipTheme: ChipThemeData(
      backgroundColor: AppColors.darkSurface,
      selectedColor: AppColors.primaryPurple,
      labelStyle: AppTextStyles.labelMedium(lang).copyWith(color: Colors.white),
      padding: ResponsiveHelper.padding(horizontal: 12, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
      ),
    ),

    bottomAppBarTheme: const BottomAppBarThemeData(
      color: AppColors.darkSurface,
      elevation: 0,
    ),

    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.darkSurface,
      surfaceTintColor: AppColors.darkSurface,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ResponsiveHelper.radius(20)),
        ),
      ),
    ),

    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.darkSurface,
      contentTextStyle: AppTextStyles.bodyMedium(
        lang,
      ).copyWith(color: Colors.white),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(8)),
      ),
    ),

    textTheme: TextTheme(
      displayLarge: AppTextStyles.displayLarge(
        lang,
      ).copyWith(color: Colors.white),
      displayMedium: AppTextStyles.displayMedium(
        lang,
      ).copyWith(color: Colors.white),
      displaySmall: AppTextStyles.displaySmall(
        lang,
      ).copyWith(color: Colors.white),
      headlineLarge: AppTextStyles.headingLarge(
        lang,
      ).copyWith(color: Colors.white),
      headlineMedium: AppTextStyles.headingMedium(
        lang,
      ).copyWith(color: Colors.white),
      headlineSmall: AppTextStyles.headingSmall(
        lang,
      ).copyWith(color: Colors.white),
      titleLarge: AppTextStyles.titleLarge(lang).copyWith(color: Colors.white),
      titleMedium: AppTextStyles.titleMedium(
        lang,
      ).copyWith(color: Colors.white),
      titleSmall: AppTextStyles.titleSmall(lang).copyWith(color: Colors.white),
      bodyLarge: AppTextStyles.bodyLarge(lang).copyWith(color: Colors.white),
      bodyMedium: AppTextStyles.bodyMedium(lang).copyWith(color: Colors.white),
      bodySmall: AppTextStyles.bodySmall(lang).copyWith(color: Colors.white70),
      labelLarge: AppTextStyles.labelLarge(lang).copyWith(color: Colors.white),
      labelMedium: AppTextStyles.labelMedium(
        lang,
      ).copyWith(color: Colors.white),
      labelSmall: AppTextStyles.labelSmall(
        lang,
      ).copyWith(color: Colors.white70),
    ),
  );
}
