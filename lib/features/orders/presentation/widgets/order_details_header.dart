import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/theme/app_colors_extension.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../domain/entities/order.dart';
import '../utils/order_status_extension.dart';

class OrderDetailsHeader extends StatelessWidget {
  final Order order;

  const OrderDetailsHeader({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final statusColor = order.status.color;
    return Container(
      width: double.infinity,
      padding: ResponsiveHelper.padding(all: 16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        boxShadow: [
          BoxShadow(
            color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.05),
            blurRadius: ResponsiveHelper.radius(10),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            _getStatusIcon(),
            color: statusColor,
            size: ResponsiveHelper.radius(48),
          ),
          SizedBox(height: ResponsiveHelper.height(12)),
          Text(
            '${'order'.tr()} #${order.id.length >= 8 ? order.id.substring(0, 8) : order.id}',
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(18),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
          Text(
            DateFormat.yMMMd().add_jm().format(order.date),
            style: TextStyle(color: theme.hintColor),
          ),
          SizedBox(height: ResponsiveHelper.height(12)),
          Container(
            padding: ResponsiveHelper.padding(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
            ),
            child: Text(
              order.status.localizedName,
              style: TextStyle(
                color: statusColor,
                fontWeight: FontWeight.bold,
                fontSize: ResponsiveHelper.fontSize(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getStatusIcon() {
    switch (order.status) {
      case OrderStatus.delivered:
        return Icons.check_circle;
      case OrderStatus.cancelled:
        return Icons.cancel;
      default:
        return Icons.local_shipping;
    }
  }
}
