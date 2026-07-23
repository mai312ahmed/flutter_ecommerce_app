import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/order_cubit.dart';

class PlaceOrderButton extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPressed;

  const PlaceOrderButton({
    super.key,
    required this.isLoading,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderCubit, OrderState>(
      builder: (context, orderState) {
        final isProcessing =
            orderState.status == OrderLoadingStatus.placingOrder || isLoading;

        return SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isProcessing ? null : onPressed,
            style: ElevatedButton.styleFrom(
              padding: ResponsiveHelper.padding(vertical: 16),
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(
                  ResponsiveHelper.radius(12),
                ),
              ),
            ),
            child: isProcessing
                ? SizedBox(
                    height: ResponsiveHelper.height(20),
                    width: ResponsiveHelper.width(20),
                    child: CircularProgressIndicator(
                      color: Theme.of(context).colorScheme.onPrimary,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    'checkout.place_order'.tr(),
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(16),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }
}
