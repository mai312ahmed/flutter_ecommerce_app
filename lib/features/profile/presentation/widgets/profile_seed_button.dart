import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/services/product_seeding_service.dart';
import '../../../../core/utils/responsive_helper.dart';

class ProfileSeedButton extends StatelessWidget {
  const ProfileSeedButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final warningColor = colorsExtension?.warning ?? Colors.orange;

    return IconButton(
      onPressed: () => _handleForceSeed(context),
      icon: Container(
        padding: ResponsiveHelper.padding(all: 10),
        decoration: BoxDecoration(
          color: warningColor.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.cloud_upload_outlined,
          color: warningColor,
          size: ResponsiveHelper.radius(20),
        ),
      ),
    );
  }

  Future<void> _handleForceSeed(BuildContext context) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    final success = await sl<ProductSeedingService>().forceSeed();

    if (context.mounted) {
      Navigator.pop(context);
      final theme = Theme.of(context);
      final colorsExtension = theme.extension<AppColorsExtension>();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success
                ? 'profile.products_uploaded'.tr()
                : 'profile.products_upload_failed'.tr(),
          ),
          backgroundColor: success
              ? (colorsExtension?.success ?? Colors.green)
              : theme.colorScheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
