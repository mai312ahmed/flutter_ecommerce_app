import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/extensions.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ErrorIcon extends StatelessWidget {
  const ErrorIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: ResponsiveHelper.padding(all: 20),
      decoration: BoxDecoration(
        color: colors.errorContainer,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.cloud_off_rounded,
        color: colors.onErrorContainer,
        size: ResponsiveHelper.radius(64),
      ),
    );
  }
}
