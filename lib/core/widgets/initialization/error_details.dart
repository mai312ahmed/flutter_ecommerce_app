import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/extensions.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/app_text.dart';

class ErrorDetails extends StatelessWidget {
  final Object error;

  const ErrorDetails({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: ResponsiveHelper.padding(all: 16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(
            Icons.terminal_rounded,
            size: ResponsiveHelper.radius(18),
            color: colors.onSurfaceVariant,
          ),
          SizedBox(width: ResponsiveHelper.width(12)),
          Expanded(
            child: AppText.caption(
              error.toString(),
              color: colors.onSurface,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              customStyle: const TextStyle(fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }
}
