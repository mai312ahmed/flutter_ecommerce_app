import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductSizeSelector extends StatelessWidget {
  final List<String> sizes;
  final int selectedIndex;
  final ValueChanged<int> onSizeSelected;
  final Map<String, int>? stockPerSize;

  const ProductSizeSelector({
    super.key,
    required this.sizes,
    required this.selectedIndex,
    required this.onSizeSelected,
    this.stockPerSize,
  });

  @override
  Widget build(BuildContext context) {
    if (sizes.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final warningColor = colorsExtension?.warning ?? Colors.orange;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'product_details.select_size'.tr(),
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(14),
            fontWeight: FontWeight.bold,
            color: theme.textTheme.titleMedium?.color,
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(8)),
        Wrap(
          spacing: ResponsiveHelper.width(12),
          runSpacing: ResponsiveHelper.height(12),
          children: List.generate(sizes.length, (index) {
            final isSelected = selectedIndex == index;
            final sizeName = sizes[index];
            final stock = stockPerSize?[sizeName];
            final isOutOfStock = stock != null && stock <= 0;
            final isLowStock = stock != null && stock > 0 && stock <= 5;

            return GestureDetector(
              onTap: isOutOfStock ? null : () => onSizeSelected(index),
              child: Opacity(
                opacity: isOutOfStock ? 0.5 : 1.0,
                child: Container(
                  width: ResponsiveHelper.radius(50),
                  height: ResponsiveHelper.radius(50),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? theme.primaryColor
                        : theme.cardColor,
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.radius(12),
                    ),
                    border: Border.all(
                      color: isSelected
                          ? theme.primaryColor
                          : isLowStock
                          ? warningColor
                          : theme.dividerColor.withValues(alpha: 0.2),
                      width: isLowStock && !isSelected ? 1.5 : 1.0,
                    ),
                    boxShadow: [
                      if (isSelected)
                        BoxShadow(
                          color: theme.primaryColor.withValues(alpha: 0.3),
                          blurRadius: ResponsiveHelper.radius(8),
                          offset: Offset(0, ResponsiveHelper.height(4)),
                        ),
                    ],
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Center(
                        child: Text(
                          sizes[index],
                          style: TextStyle(
                            color: isSelected
                                ? theme.colorScheme.onPrimary
                                : isOutOfStock
                                ? theme.disabledColor
                                : theme.textTheme.bodyLarge?.color,
                            fontWeight: FontWeight.bold,
                            fontSize: ResponsiveHelper.fontSize(12),
                            decoration: isOutOfStock
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      ),
                      if (isLowStock)
                        PositionedDirectional(
                          top: -2,
                          end: -2,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: warningColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
        if (stockPerSize != null &&
            sizes.isNotEmpty &&
            stockPerSize![sizes[selectedIndex]] != null &&
            stockPerSize![sizes[selectedIndex]]! > 0 &&
            stockPerSize![sizes[selectedIndex]]! <= 5)
          Padding(
            padding: EdgeInsets.only(top: ResponsiveHelper.height(8)),
            child: Row(
              children: [
                Icon(Icons.info_outline, color: warningColor, size: 16),
                SizedBox(width: ResponsiveHelper.width(4)),
                Text(
                  'product_details.low_stock'.tr(),
                  style: TextStyle(
                    color: warningColor,
                    fontSize: ResponsiveHelper.fontSize(12),
                  ),
                ),
                Text(
                  ' (${stockPerSize![sizes[selectedIndex]]} ${"common.left".tr()})',
                  style: TextStyle(
                    color: warningColor,
                    fontSize: ResponsiveHelper.fontSize(12),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
