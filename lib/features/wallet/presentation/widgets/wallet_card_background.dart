import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class WalletCardBackground extends StatelessWidget {
  final Widget child;

  const WalletCardBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: ResponsiveHelper.padding(all: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).primaryColor,
            Theme.of(context).primaryColor.withValues(alpha: 0.8),
            Theme.of(context).primaryColor.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(24)),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.4),
            blurRadius: ResponsiveHelper.radius(15),
            offset: Offset(0, ResponsiveHelper.height(8)),
          ),
        ],
      ),
      child: Stack(
        children: [
          PositionedDirectional(
            end: -ResponsiveHelper.width(20),
            top: -ResponsiveHelper.height(20),
            child: Opacity(
              opacity: 0.1,
              child: Container(
                width: ResponsiveHelper.width(150),
                height: ResponsiveHelper.width(150),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onPrimary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          PositionedDirectional(
            start: ResponsiveHelper.width(40),
            bottom: -ResponsiveHelper.height(30),
            child: Opacity(
              opacity: 0.05,
              child: Container(
                width: ResponsiveHelper.width(100),
                height: ResponsiveHelper.width(100),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onPrimary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}
