import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import '../cubit/product_cubit.dart';

class ProductErrorState extends StatelessWidget {
  final String message;

  const ProductErrorState({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: ResponsiveHelper.radius(48),
            color: Colors.red,
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          Text(message),
          SizedBox(height: ResponsiveHelper.height(16)),
          ElevatedButton(
            onPressed: () {
              context.read<ProductCubit>().loadProducts(
                languageCode: context.locale.languageCode,
              );
            },
            child: Text('common.retry'.tr()),
          ),
        ],
      ),
    );
  }
}
