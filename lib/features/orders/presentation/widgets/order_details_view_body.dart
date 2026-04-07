import 'package:flutter/material.dart';
import '../../domain/entities/order.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../widgets/order_details_header.dart';
import '../widgets/order_items_list.dart';
import '../widgets/order_info_card.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/order_action_buttons.dart';

class OrderDetailsViewBody extends StatelessWidget {
  final Order order;

  const OrderDetailsViewBody({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: SingleChildScrollView(
          padding: ResponsiveHelper.padding(all: 16),
          child: Column(
            children: [
              OrderDetailsHeader(order: order),
              SizedBox(height: ResponsiveHelper.height(20)),
              OrderItemsList(items: order.items),
              SizedBox(height: ResponsiveHelper.height(20)),
              OrderInfoCard(
                shippingAddress: order.shippingAddress,
                paymentMethod: order.paymentMethod,
              ),
              SizedBox(height: ResponsiveHelper.height(20)),
              OrderSummaryCard(finalPrice: order.finalPrice),
              OrderActionButtons(order: order),
            ],
          ),
        ),
      ),
    );
  }
}
