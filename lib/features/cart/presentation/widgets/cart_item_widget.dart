import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';

class CartItemWidget extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;
  final VoidCallback? onTap;
  final ValueChanged<bool?>? onSelectionChanged;

  const CartItemWidget({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
    this.onTap,
    this.onSelectionChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: ResponsiveHelper.height(16)),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
          boxShadow: [
            BoxShadow(
              color: (colorsExtension?.shadow ?? Colors.black)
                  .withValues(alpha: isDark ? 0.26 : 0.08),
              blurRadius: 20,
              offset: const Offset(0, 5),
              spreadRadius: 2,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(ResponsiveHelper.width(12)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildCheckbox(context),

              SizedBox(width: ResponsiveHelper.width(12)),

              _buildProductImage(context),

              SizedBox(width: ResponsiveHelper.width(12)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.product.localizedTitle(
                              context.locale.languageCode,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: ResponsiveHelper.fontSize(15),
                              height: 1.2,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            start: ResponsiveHelper.width(4),
                          ),
                          child: InkWell(
                            onTap: onRemove,
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Icon(
                                Icons.delete_outline_rounded,
                                color: theme.colorScheme.error.withValues(
                                  alpha: 0.8,
                                ),
                                size: ResponsiveHelper.fontSize(20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: ResponsiveHelper.height(8)),

                    if (item.color != null || item.size != null)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: ResponsiveHelper.width(8),
                          vertical: ResponsiveHelper.height(4),
                        ),
                        decoration: BoxDecoration(
                          color: theme.dividerColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            ResponsiveHelper.radius(6),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (item.color != null) ...[
                              Text(
                                '${'common.color'.tr()}: ',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.textTheme.bodyMedium?.color
                                      ?.withValues(alpha: 0.8),
                                  fontWeight: FontWeight.w500,
                                  fontSize: ResponsiveHelper.fontSize(11),
                                ),
                              ),
                              Container(
                                width: ResponsiveHelper.width(14),
                                height: ResponsiveHelper.width(14),
                                margin: EdgeInsetsDirectional.only(
                                  end: item.size != null
                                      ? ResponsiveHelper.width(8)
                                      : 0,
                                ),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _parseColor(item.color!),
                                  border: Border.all(
                                    color: theme.dividerColor.withValues(
                                      alpha: 0.2,
                                    ),
                                    width: 1,
                                  ),
                                ),
                              ),
                            ],
                            if (item.color != null && item.size != null)
                              Text(
                                ' | ',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.textTheme.bodyMedium?.color
                                      ?.withValues(alpha: 0.8),
                                  fontWeight: FontWeight.w500,
                                  fontSize: ResponsiveHelper.fontSize(11),
                                ),
                              ),
                            if (item.size != null)
                              Text(
                                '${'common.size'.tr()}: ${item.size}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.textTheme.bodyMedium?.color
                                      ?.withValues(alpha: 0.8),
                                  fontWeight: FontWeight.w500,
                                  fontSize: ResponsiveHelper.fontSize(11),
                                ),
                              ),
                          ],
                        ),
                      ),

                    if (item.size != null &&
                        item.product.colorStock != null) ...[
                      Builder(
                        builder: (context) {
                          final stock = (item.color != null)
                              ? item.product.colorStock?[item.color!]?[item
                                    .size!]
                              : item.product.colorStock?['default']?[item
                                    .size!];

                          if (stock != null && stock <= 5) {
                            return Padding(
                              padding: EdgeInsets.only(
                                top: ResponsiveHelper.height(6),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.info_outline,
                                    color: colorsExtension?.warning ?? Colors.orange,
                                    size: 14,
                                  ),
                                  SizedBox(width: ResponsiveHelper.width(4)),
                                  Text(
                                    'cart.low_stock'.tr(),
                                    style: TextStyle(
                                      color: colorsExtension?.warning ?? Colors.orange,
                                      fontSize: ResponsiveHelper.fontSize(11),
                                    ),
                                  ),
                                  Text(
                                    ' ($stock ${"common.left".tr()})',
                                    style: TextStyle(
                                      color: colorsExtension?.warning ?? Colors.orange,
                                      fontSize: ResponsiveHelper.fontSize(11),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ],

                    SizedBox(height: ResponsiveHelper.height(12)),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${"common.currency".tr()} ${item.product.price}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.w800,
                            fontSize: ResponsiveHelper.fontSize(16),
                          ),
                        ),

                        _buildQuantitySelector(context),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () => onSelectionChanged?.call(!item.isSelected),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: ResponsiveHelper.width(22),
        height: ResponsiveHelper.width(22),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: item.isSelected
              ? theme.primaryColor
              : Colors.transparent,
          border: Border.all(
            color: item.isSelected
                ? theme.primaryColor
                : theme.disabledColor.withValues(alpha: 0.5),
            width: 2,
          ),
        ),
        child: item.isSelected
            ? Icon(
                Icons.check,
                size: ResponsiveHelper.fontSize(14),
                color: theme.colorScheme.onPrimary,
              )
            : null,
      ),
    );
  }

  Widget _buildProductImage(BuildContext context) {
    return Hero(
      tag:
          'cart_image_${item.product.id}_${item.color ?? ''}_${item.size ?? ''}',
      child: Container(
        width: ResponsiveHelper.width(85),
        height: ResponsiveHelper.width(85),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          color: Theme.of(context).cardColor,
          border: Border.all(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          child: CachedNetworkImage(
            imageUrl: item.product.image,
            fit: BoxFit.cover,
            placeholder: (context, url) => CustomShimmer.rectangular(
              height: ResponsiveHelper.width(85),
              width: ResponsiveHelper.width(85),
            ),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),
        ),
      ),
    );
  }

  Widget _buildQuantitySelector(BuildContext context) {
    final colorsExtension = Theme.of(context).extension<AppColorsExtension>();
    final theme = Theme.of(context);
    int? maxStock;
    if (item.product.colorStock != null) {
      if (item.color != null && item.size != null) {
        maxStock = item.product.colorStock?[item.color!]?[item.size!];
      } else if (item.size != null) {
        maxStock = item.product.colorStock?['default']?[item.size!];
      }
    }
    maxStock ??= item.product.totalStock;

    final canIncrement = maxStock == null || item.quantity < maxStock;

    return Container(
      decoration: BoxDecoration(
        color: theme.dividerColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(24)),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.1),
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(4),
        vertical: ResponsiveHelper.height(2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _quantityBtn(context, Icons.remove, onDecrement),
          SizedBox(
            width: ResponsiveHelper.width(20),
            child: Text(
              '${item.quantity}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: ResponsiveHelper.fontSize(14),
              ),
            ),
          ),
          _quantityBtn(context, Icons.add, () {
            if (canIncrement) {
              onIncrement();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('cart.max_stock_reached'.tr()),
                  backgroundColor: colorsExtension?.warning ?? Colors.orange,
                ),
              );
            }
          }),
        ],
      ),
    );
  }

  Widget _quantityBtn(
    BuildContext context,
    IconData icon,
    VoidCallback? onTap,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: EdgeInsets.all(ResponsiveHelper.width(5)),
          child: Icon(
            icon,
            size: ResponsiveHelper.fontSize(16),
            color: onTap != null
                ? Theme.of(context).textTheme.bodyMedium?.color
                : Theme.of(context).disabledColor,
          ),
        ),
      ),
    );
  }

  Color _parseColor(String colorString) {
    String hexColor = colorString.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    try {
      return Color(int.parse(hexColor, radix: 16));
    } catch (e) {
      return Colors.grey;
    }
  }
}
