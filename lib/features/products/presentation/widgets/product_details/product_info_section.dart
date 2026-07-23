import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

class ProductInfoSection extends StatelessWidget {
  final Product product;

  const ProductInfoSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: ResponsiveHelper.padding(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(
                  ResponsiveHelper.radius(20),
                ),
              ),
              child: Text(
                product.category.tr().toUpperCase(),
                style: TextStyle(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: ResponsiveHelper.fontSize(11),
                ),
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.star,
                  color: colorsExtension?.ratingActive ?? Colors.amber,
                  size: ResponsiveHelper.radius(20),
                ),
                SizedBox(width: ResponsiveHelper.width(4)),
                Text(
                  '${product.rating.rate.toStringAsFixed(1)} (${product.rating.count} ${'product_details.reviews'.tr()})',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: ResponsiveHelper.fontSize(12),
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
              ],
            ),
          ],
        ),

        SizedBox(height: ResponsiveHelper.height(16)),

        Text(
          product.localizedTitle(context.locale.languageCode),
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(20),
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleLarge?.color,
          ),
        ),
      ],
    );
  }
}
