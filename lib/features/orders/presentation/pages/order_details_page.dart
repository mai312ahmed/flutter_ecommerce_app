import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/order_cubit.dart';
import '../widgets/order_details_view_body.dart';

class OrderDetailsPage extends StatelessWidget {
  final Order order;

  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<OrderCubit>(),
      child: OrderDetailsView(order: order),
    );
  }
}

class OrderDetailsView extends StatelessWidget {
  final Order order;

  const OrderDetailsView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('order_details.title'.tr()),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocListener<OrderCubit, OrderState>(
        listener: _onOrderStateChanged,
        child: SafeArea(child: OrderDetailsViewBody(order: order)),
      ),
    );
  }

  void _onOrderStateChanged(BuildContext context, OrderState state) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    if (state.status == OrderLoadingStatus.loaded) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('order_action.cancel_success'.tr()),
          backgroundColor: colorsExtension?.success ?? Colors.green,
        ),
      );
      Navigator.pop(context, true);
    } else if (state.status == OrderLoadingStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.errorMessage),
          backgroundColor: theme.colorScheme.error,
        ),
      );
    }
  }
}
