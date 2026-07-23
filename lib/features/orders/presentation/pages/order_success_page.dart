import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();

    return Scaffold(
      body: Center(
        child: Padding(
          padding: ResponsiveHelper.padding(all: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline,
                color: colorsExtension?.success ?? Colors.green,
                size: ResponsiveHelper.radius(100),
              ),
              SizedBox(height: ResponsiveHelper.height(24)),
              Text(
                'order_success.title'.tr(),
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(24),
                  fontWeight: FontWeight.bold,
                  color: theme.textTheme.titleLarge?.color,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: ResponsiveHelper.height(16)),
              Text(
                'order_success.message'.tr(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: ResponsiveHelper.fontSize(16),
                  color: theme.hintColor,
                  height: 1.5,
                ),
              ),
              SizedBox(height: ResponsiveHelper.height(48)),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRouter.home,
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: ResponsiveHelper.padding(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.radius(12),
                      ),
                    ),
                  ),
                  child: Text(
                    'order_success.back_to_home'.tr(),
                    style: TextStyle(fontSize: ResponsiveHelper.fontSize(16)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
