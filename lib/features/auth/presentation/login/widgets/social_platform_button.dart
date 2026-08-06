import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import '../../../../../core/utils/responsive_helper.dart';

class SocialPlatformButton extends StatelessWidget {
  final String label;
  final dynamic icon;
  final Color iconColor;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final bool isLoading;

  const SocialPlatformButton({
    super.key,
    required this.label,
    required this.icon,
    required this.iconColor,
    this.onPressed,
    required this.backgroundColor,
    required this.textColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorsExtension = Theme.of(context).extension<AppColorsExtension>();
    return Container(
      width: double.infinity,
      height: ResponsiveHelper.height(56, min: 52, max: 64),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.radius(16, min: 12, max: 20),
        ),
        boxShadow: [
          BoxShadow(
            color: (colorsExtension?.shadow ?? Colors.black)
                .withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              ResponsiveHelper.radius(16, min: 12, max: 20),
            ),
            side: BorderSide(
              color: (backgroundColor == Colors.white ||
                      backgroundColor == const Color(0xFF303030))
                  ? (Theme.of(context).brightness == Brightness.dark
                      ? Colors.grey[800]!
                      : Colors.grey[200]!)
                  : Colors.transparent,
              width: 1,
            ),
          ),
        ),
        child: isLoading ? _buildLoading() : _buildContent(),
      ),
    );
  }

  Widget _buildLoading() {
    return SizedBox(
      height: ResponsiveHelper.height(24),
      width: ResponsiveHelper.height(24),
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation<Color>(textColor),
      ),
    );
  }

  Widget _buildContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon is FaIconData)
          FaIcon(
            icon as FaIconData,
            color: iconColor,
            size: ResponsiveHelper.fontSize(20, min: 18, max: 24),
          )
        else if (icon is IconData)
          Icon(
            icon as IconData,
            color: iconColor,
            size: ResponsiveHelper.fontSize(20, min: 18, max: 24),
          ),
        SizedBox(width: ResponsiveHelper.width(12)),
        Text(
          label,
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(16, min: 15, max: 18),
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
