import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_text_styles.dart';

enum AppTextStyleType {
  displayLarge,
  displayMedium,
  displaySmall,
  headingLarge,
  headingMedium,
  headingSmall,
  titleLarge,
  titleMedium,
  titleSmall,
  bodyLarge,
  bodyMedium,
  bodySmall,
  labelLarge,
  labelMedium,
  labelSmall,
  button,
  caption,
  price,
}

/// Unified Typography Widget for the application.
/// Allows using predefined text styles (h1, h2, body, caption, button)
/// without manually declaring TextStyle everywhere.
class AppText extends StatelessWidget {
  final String text;
  final AppTextStyleType styleType;
  final Color? color;
  final FontWeight? fontWeight;
  final double? fontSize;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextStyle? customStyle;

  const AppText(
    this.text, {
    super.key,
    this.styleType = AppTextStyleType.bodyMedium,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  });

  const AppText.h1(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  }) : styleType = AppTextStyleType.headingLarge;

  const AppText.h2(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  }) : styleType = AppTextStyleType.headingMedium;

  const AppText.h3(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  }) : styleType = AppTextStyleType.headingSmall;

  const AppText.body(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  }) : styleType = AppTextStyleType.bodyMedium;

  const AppText.caption(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  }) : styleType = AppTextStyleType.caption;

  const AppText.button(
    this.text, {
    super.key,
    this.color,
    this.fontWeight,
    this.fontSize,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.customStyle,
  }) : styleType = AppTextStyleType.button;

  @override
  Widget build(BuildContext context) {
    String lang = 'ar';
    try {
      lang = context.locale.languageCode;
    } catch (_) {
      lang = 'ar';
    }

    TextStyle baseStyle;

    switch (styleType) {
      case AppTextStyleType.displayLarge:
        baseStyle = AppTextStyles.displayLarge(lang);
        break;
      case AppTextStyleType.displayMedium:
        baseStyle = AppTextStyles.displayMedium(lang);
        break;
      case AppTextStyleType.displaySmall:
        baseStyle = AppTextStyles.displaySmall(lang);
        break;
      case AppTextStyleType.headingLarge:
        baseStyle = AppTextStyles.headingLarge(lang);
        break;
      case AppTextStyleType.headingMedium:
        baseStyle = AppTextStyles.headingMedium(lang);
        break;
      case AppTextStyleType.headingSmall:
        baseStyle = AppTextStyles.headingSmall(lang);
        break;
      case AppTextStyleType.titleLarge:
        baseStyle = AppTextStyles.titleLarge(lang);
        break;
      case AppTextStyleType.titleMedium:
        baseStyle = AppTextStyles.titleMedium(lang);
        break;
      case AppTextStyleType.titleSmall:
        baseStyle = AppTextStyles.titleSmall(lang);
        break;
      case AppTextStyleType.bodyLarge:
        baseStyle = AppTextStyles.bodyLarge(lang);
        break;
      case AppTextStyleType.bodyMedium:
        baseStyle = AppTextStyles.bodyMedium(lang);
        break;
      case AppTextStyleType.bodySmall:
        baseStyle = AppTextStyles.bodySmall(lang);
        break;
      case AppTextStyleType.labelLarge:
        baseStyle = AppTextStyles.labelLarge(lang);
        break;
      case AppTextStyleType.labelMedium:
        baseStyle = AppTextStyles.labelMedium(lang);
        break;
      case AppTextStyleType.labelSmall:
        baseStyle = AppTextStyles.labelSmall(lang);
        break;
      case AppTextStyleType.button:
        baseStyle = AppTextStyles.button(lang);
        break;
      case AppTextStyleType.caption:
        baseStyle = AppTextStyles.caption(lang);
        break;
      case AppTextStyleType.price:
        baseStyle = AppTextStyles.price(lang);
        break;
    }

    final theme = Theme.of(context);
    final defaultColor = color ??
        (styleType == AppTextStyleType.caption || styleType == AppTextStyleType.bodySmall
            ? theme.colorScheme.onSurfaceVariant
            : theme.colorScheme.onSurface);

    final finalStyle = baseStyle.copyWith(
      color: defaultColor,
      fontWeight: fontWeight,
      fontSize: fontSize,
    ).merge(customStyle);

    return Text(
      text,
      style: finalStyle,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
