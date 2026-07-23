import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class SplashLoadingIndicator extends StatelessWidget {
  const SplashLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: ResponsiveHelper.width(40, min: 30, max: 50),
      height: ResponsiveHelper.height(40, min: 30, max: 50),
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
          Theme.of(context).colorScheme.onPrimary,
        ),
        strokeWidth: ResponsiveHelper.width(3, min: 2, max: 4),
      ),
    );
  }
}
