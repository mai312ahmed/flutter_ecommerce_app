import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import '../../domain/entities/order_item.dart';

class OrderItemsList extends StatelessWidget {
  final List<OrderItem> items;

  const OrderItemsList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (items.isEmpty) {
      return Padding(
        padding: ResponsiveHelper.padding(vertical: 8),
        child: Center(
          child: Text(
            'orders.no_items'.tr(),
            style: TextStyle(
              color: theme.hintColor,
              fontStyle: FontStyle.italic,
              fontSize: ResponsiveHelper.fontSize(14),
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      separatorBuilder: (context, index) =>
          Divider(height: ResponsiveHelper.height(24)),
      itemBuilder: (context, index) => _buildItem(context, items[index]),
    );
  }

  Widget _buildItem(BuildContext context, OrderItem item) {
    final theme = Theme.of(context);
    return Padding(
      padding: ResponsiveHelper.padding(vertical: 8),
      child: Row(
        children: [
          _buildImage(context, item.productImage),
          SizedBox(width: ResponsiveHelper.width(16)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(4)),
                Text(
                  '${item.quantity} x ${'common.currency'.tr()}${item.price}',
                  style: TextStyle(
                    color: theme.hintColor,
                    fontSize: ResponsiveHelper.fontSize(12),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${'common.currency'.tr()}${(item.price * item.quantity).toStringAsFixed(2)}',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: ResponsiveHelper.fontSize(14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(BuildContext context, String imageUrl) {
    final theme = Theme.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(ResponsiveHelper.radius(8)),
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: ResponsiveHelper.width(60),
        height: ResponsiveHelper.width(60),
        fit: BoxFit.cover,
        errorWidget: (context, url, error) => Container(
          color: theme.dividerColor.withValues(alpha: 0.1),
          child: Icon(Icons.image_not_supported, color: theme.hintColor),
        ),
      ),
    );
  }
}
