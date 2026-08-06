import 'package:flutter/material.dart';
import '../utils/extensions.dart';
import '../utils/responsive_helper.dart';
import 'app_text.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? borderRadius;
  final Widget? icon;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius,
    this.icon,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveHeight = height ?? 50.0;
    final effectiveBorderRadius = borderRadius ?? 12.0;
    final buttonColor = backgroundColor ?? context.colors.primary;
    final contentColor = textColor ?? context.colors.onPrimary;

    return SizedBox(
      width: width != null ? ResponsiveHelper.width(width!) : null,
      height: ResponsiveHelper.height(effectiveHeight),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: contentColor,
          padding: padding ?? ResponsiveHelper.padding(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ResponsiveHelper.radius(effectiveBorderRadius),
            ),
          ),
          elevation: 2,
        ),
        child: isLoading
            ? SizedBox(
                width: ResponsiveHelper.radius(24),
                height: ResponsiveHelper.radius(24),
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(contentColor),
                ),
              )
            : icon != null
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      icon!,
                      SizedBox(width: ResponsiveHelper.width(8)),
                      AppText.button(
                        text,
                        color: contentColor,
                        fontWeight: FontWeight.w600,
                        fontSize: ResponsiveHelper.fontSize(16),
                      ),
                    ],
                  )
                : AppText.button(
                    text,
                    color: contentColor,
                    fontWeight: FontWeight.w600,
                    fontSize: ResponsiveHelper.fontSize(16),
                  ),
      ),
    );
  }
}
