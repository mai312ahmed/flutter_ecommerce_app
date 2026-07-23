import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/order_cubit.dart';

import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/orders_shimmer.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/utils/order_status_extension.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<OrderCubit>()..loadOrders(),
      child: Scaffold(
        extendBody: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text('menu.orders'.tr()),
          centerTitle: true,
          backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
          elevation: 0,
        ),
        body: BlocBuilder<OrderCubit, OrderState>(
          builder: (context, state) {
            if (state.status == OrderLoadingStatus.loading) {
              return const OrdersShimmer();
            } else if (state.status == OrderLoadingStatus.error) {
              return Center(
                child: Text(
                  state.errorMessage.isEmpty
                      ? 'errors.general_error'.tr()
                      : state.errorMessage.tr(),
                  textAlign: TextAlign.center,
                ),
              );
            } else if (state.orders.isEmpty) {
              return Center(
                child: Text('tracking.placed'.tr()),
              ); // Placeholder if empty
            }

            return SafeArea(
              bottom: false,
              child: ListView.builder(
                padding: ResponsiveHelper.padding(
                  all: 16,
                ).copyWith(bottom: ResponsiveHelper.height(100)),
                itemCount: state.orders.length,
                itemBuilder: (context, index) {
                  final theme = Theme.of(context);
                  final colorsExtension = theme.extension<AppColorsExtension>();
                  final order = state.orders[index];
                  final statusText = order.status.localizedName;
                  final statusColor = order.status.color;

                  return Container(
                    margin: EdgeInsets.only(
                      bottom: ResponsiveHelper.height(16),
                    ),
                    decoration: BoxDecoration(
                      color: theme.cardColor,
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
                    child: InkWell(
                      onTap: () async {
                        final result = await Navigator.pushNamed(
                          context,
                          AppRouter.orderDetails,
                          arguments: order,
                        );
                        if (result == true && context.mounted) {
                          context.read<OrderCubit>().loadOrders();
                        }
                      },
                      borderRadius: BorderRadius.circular(
                        ResponsiveHelper.radius(16),
                      ),
                      child: Padding(
                        padding: ResponsiveHelper.padding(all: 16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: ResponsiveHelper.padding(all: 10),
                                  decoration: BoxDecoration(
                                    color: Theme.of(
                                      context,
                                    ).primaryColor.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.local_shipping_rounded,
                                    color: Theme.of(context).primaryColor,
                                    size: ResponsiveHelper.radius(24),
                                  ),
                                ),
                                SizedBox(width: ResponsiveHelper.width(16)),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${'order'.tr()} #${order.id.length >= 8 ? order.id.substring(0, 8) : order.id}',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: ResponsiveHelper.fontSize(
                                            16,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: ResponsiveHelper.height(4),
                                      ),
                                      Text(
                                        DateFormat.yMMMd().add_jm().format(
                                          order.date,
                                        ),
                                        style: TextStyle(
                                          color: Theme.of(
                                            context,
                                          ).textTheme.bodySmall?.color,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '\$${order.finalPrice.toStringAsFixed(2)}',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: ResponsiveHelper.fontSize(16),
                                      ),
                                    ),
                                    SizedBox(
                                      height: ResponsiveHelper.height(4),
                                    ),
                                    Container(
                                      padding: ResponsiveHelper.padding(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          ResponsiveHelper.radius(12),
                                        ),
                                      ),
                                      child: Text(
                                        statusText,
                                        style: TextStyle(
                                          color: statusColor,
                                          fontSize: ResponsiveHelper.fontSize(
                                            10,
                                          ),
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
