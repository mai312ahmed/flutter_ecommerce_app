import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import '../../../../core/utils/responsive_helper.dart';

class SplashLogo extends StatelessWidget {
  final Animation<double> fade;
  final Animation<double> scale;

  const SplashLogo({super.key, required this.fade, required this.scale});

  @override
  Widget build(BuildContext context) {
    final colorsExtension = Theme.of(context).extension<AppColorsExtension>();
    return FadeTransition(
      opacity: fade,
      child: ScaleTransition(
        scale: scale,
        child: Container(
          width: ResponsiveHelper.width(150, min: 120, max: 200),
          height: ResponsiveHelper.height(150, min: 120, max: 200),
          decoration: BoxDecoration(
            gradient: colorsExtension?.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: (colorsExtension?.shadow ?? Colors.black)
                    .withValues(alpha: 0.2),
                blurRadius: ResponsiveHelper.width(20),
                offset: Offset(0, ResponsiveHelper.height(10)),
              ),
            ],
          ),
          child: Center(
            child: Text(
              '🛍️',
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(80, min: 60, max: 100),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
