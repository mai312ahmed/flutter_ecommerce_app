import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_card.dart';

class WishlistGrid extends StatelessWidget {
  final List<Product> products;

  const WishlistGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: ResponsiveHelper.padding(
        top: 24,
        bottom: 24,
        horizontal: 16,
      ),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveHelper.isDesktop(context)
            ? 4
            : ResponsiveHelper.isTablet(context)
                ? 3
                : 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: ResponsiveHelper.width(16),
        mainAxisSpacing: ResponsiveHelper.height(16),
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return ProductCard(
          product: product,
          onTap: () {
            Navigator.pushNamed(
              context,
              AppRouter.productDetails,
              arguments: product,
            );
          },
        );
      },
    );
  }
}
