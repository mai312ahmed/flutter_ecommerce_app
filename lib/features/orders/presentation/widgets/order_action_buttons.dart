import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../domain/entities/order.dart';
import '../cubit/order_cubit.dart';

class OrderActionButtons extends StatelessWidget {
  final Order order;

  const OrderActionButtons({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    // Condition for Cancel: received, confirmed, processing (before shipped)
    final canCancel =
        order.status == OrderStatus.received ||
        order.status == OrderStatus.confirmed ||
        order.status == OrderStatus.processing;

    // Condition for Return: delivered
    final canReturn = order.status == OrderStatus.delivered;

    // Condition for Cancel Return: returned
    final canCancelReturn = order.status == OrderStatus.returned;

    return BlocBuilder<OrderCubit, OrderState>(
      builder: (context, state) {
        final isLoading =
            state.status == OrderLoadingStatus.loading ||
            state.status == OrderLoadingStatus.returningOrder ||
            state.status == OrderLoadingStatus.cancellingReturn;

        return Column(
          children: [
            if (order.status != OrderStatus.cancelled &&
                order.status != OrderStatus.delivered &&
                order.status != OrderStatus.returned)
              _buildTrackButton(context),
            if (canCancel) _buildCancelButton(context, isLoading),
            if (canReturn) _buildReturnButton(context, isLoading),
            if (canCancelReturn) _buildCancelReturnButton(context, isLoading),
          ],
        );
      },
    );
  }

  Widget _buildTrackButton(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: ResponsiveHelper.padding(top: 24),
      child: SizedBox(
        width: double.infinity,
        height: ResponsiveHelper.height(50),
        child: ElevatedButton(
          onPressed: () => Navigator.pushNamed(
            context,
            AppRouter.orderTracking,
            arguments: order,
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
            ),
          ),
          child: Text(
            'tracking.track_btn'.tr(),
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(16),
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCancelButton(BuildContext context, bool isLoading) {
    final theme = Theme.of(context);
    return Padding(
      padding: ResponsiveHelper.padding(top: 12),
      child: SizedBox(
        width: double.infinity,
        height: ResponsiveHelper.height(50),
        child: OutlinedButton(
          onPressed: isLoading ? null : () => _showCancelDialog(context),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: theme.colorScheme.error),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.error,
                  ),
                )
              : Text(
                  'order_action.cancel_btn'.tr(),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(16),
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.error,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildReturnButton(BuildContext context, bool isLoading) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final warningColor = colorsExtension?.warning ?? Colors.orange;
    return Padding(
      padding: ResponsiveHelper.padding(top: 12),
      child: SizedBox(
        width: double.infinity,
        height: ResponsiveHelper.height(50),
        child: OutlinedButton(
          onPressed: isLoading ? null : () => _showReturnDialog(context),
          style: OutlinedButton.styleFrom(
            side: BorderSide(color: warningColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: warningColor,
                  ),
                )
              : Text(
                  'order_action.return_btn'.tr(),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(16),
                    fontWeight: FontWeight.bold,
                    color: warningColor,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildCancelReturnButton(BuildContext context, bool isLoading) {
    final theme = Theme.of(context);
    return Padding(
      padding: ResponsiveHelper.padding(top: 12),
      child: SizedBox(
        width: double.infinity,
        height: ResponsiveHelper.height(50),
        child: ElevatedButton(
          onPressed: isLoading ? null : () => _showCancelReturnDialog(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.primaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: theme.colorScheme.onPrimary,
                  ),
                )
              : Text(
                  'order_action.cancel_return_btn'.tr(),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(16),
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
        ),
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('order_action.cancel_title'.tr()),
        content: Text('order_action.cancel_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('common.no'.tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<OrderCubit>().cancelOrder(order.id);
            },
            child: Text(
              'common.yes'.tr(),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  void _showReturnDialog(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('order_action.return_title'.tr()),
        content: Text('order_action.return_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('common.no'.tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<OrderCubit>().returnOrder(order.id);
            },
            child: Text(
              'common.yes'.tr(),
              style: TextStyle(
                color: colorsExtension?.warning ?? Colors.orange,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCancelReturnDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('order_action.cancel_return_title'.tr()),
        content: Text('order_action.cancel_return_confirm'.tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('common.no'.tr()),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<OrderCubit>().cancelReturnOrder(order.id);
            },
            child: Text(
              'common.yes'.tr(),
              style: TextStyle(color: Theme.of(context).primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
