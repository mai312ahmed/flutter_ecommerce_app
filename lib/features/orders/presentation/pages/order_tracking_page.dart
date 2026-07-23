import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/utils/order_status_extension.dart';

class OrderTrackingPage extends StatelessWidget {
  final Order order;

  const OrderTrackingPage({super.key, required this.order});

  IconData _getStatusIcon(OrderStatus status) {
    switch (status) {
      case OrderStatus.received:
        return Icons.assignment_turned_in_outlined;
      case OrderStatus.confirmed:
        return Icons.check_circle_outline;
      case OrderStatus.processing:
        return Icons.inventory_2_outlined;
      case OrderStatus.shipped:
        return Icons.local_shipping_outlined;
      case OrderStatus.outForDelivery:
        return Icons.delivery_dining_outlined;
      case OrderStatus.withDeliveryAgent:
        return Icons.person_outline;
      case OrderStatus.delivered:
        return Icons.check_circle;
      case OrderStatus.cancelled:
        return Icons.cancel_outlined;
      case OrderStatus.returned:
        return Icons.assignment_return_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final history = order.statusHistory.isNotEmpty
        ? order.statusHistory
        : [OrderStatusHistoryItem(status: order.status, date: order.date)];

    final steps = history.map((item) {
      return {
        'title': item.status.localizedName,
        'desc': '', // Dynamic descriptions can be added here if needed
        'date': DateFormat.yMMMd().add_jm().format(item.date),
        'icon': _getStatusIcon(item.status),
        'isCompleted': true,
      };
    }).toList();

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('tracking.title'.tr()),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: theme.appBarTheme.iconTheme?.color,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            padding: ResponsiveHelper.padding(all: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: ResponsiveHelper.padding(all: 20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.radius(16),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (colorsExtension?.shadow ?? Colors.black)
                            .withValues(alpha: 0.05),
                        blurRadius: ResponsiveHelper.radius(10),
                        offset: Offset(0, ResponsiveHelper.height(4)),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Icon(
                        Icons.local_shipping,
                        size: ResponsiveHelper.radius(50),
                        color: Theme.of(context).primaryColor,
                      ),
                      SizedBox(height: ResponsiveHelper.height(16)),
                      Text(
                        '${'order'.tr()} #${order.id.length >= 8 ? order.id.substring(0, 8) : order.id}',
                        style: TextStyle(
                          fontSize: ResponsiveHelper.fontSize(20),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.height(8)),
                      Text(
                        'tracking.status'.tr(),
                        style: TextStyle(
                          color: Theme.of(context).hintColor,
                          fontSize: ResponsiveHelper.fontSize(14),
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.height(4)),
                      Text(
                        order.status.localizedName,
                        style: TextStyle(
                          fontSize: ResponsiveHelper.fontSize(16),
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(24)),

                Text(
                  'tracking.status'.tr(),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(18),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(16)),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: steps.length,
                  itemBuilder: (context, index) {
                    final isLast = index == steps.length - 1;
                    final step = steps[index];
                    final isCompleted = step['isCompleted'] as bool;

                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              Container(
                                width: ResponsiveHelper.width(30),
                                height: ResponsiveHelper.width(30),
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? Theme.of(context).primaryColor
                                      : Theme.of(context).cardColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isCompleted
                                        ? Theme.of(context).primaryColor
                                        : Theme.of(
                                            context,
                                          ).dividerColor.withValues(alpha: 0.2),
                                    width: 2,
                                  ),
                                ),
                                child: isCompleted
                                    ? Icon(
                                        Icons.check,
                                        color: theme.colorScheme.onPrimary,
                                        size: ResponsiveHelper.radius(16),
                                      )
                                    : null,
                              ),
                              if (!isLast)
                                Expanded(
                                  child: Container(
                                    width: 2,
                                    color: isCompleted
                                        ? Theme.of(context).primaryColor
                                        : Theme.of(
                                            context,
                                          ).dividerColor.withValues(alpha: 0.2),
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(width: ResponsiveHelper.width(16)),
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(
                                bottom: isLast
                                    ? 0
                                    : ResponsiveHelper.height(32),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    step['title'] as String,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: ResponsiveHelper.fontSize(16),
                                      color: isCompleted
                                          ? Theme.of(
                                              context,
                                            ).textTheme.titleLarge?.color
                                          : Theme.of(context).hintColor,
                                    ),
                                  ),
                                  if ((step['date'] as String).isNotEmpty) ...[
                                    SizedBox(
                                      height: ResponsiveHelper.height(8),
                                    ),
                                    Text(
                                      step['date'] as String,
                                      style: TextStyle(
                                        color: Theme.of(
                                          context,
                                        ).hintColor.withValues(alpha: 0.7),
                                        fontSize: ResponsiveHelper.fontSize(12),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
