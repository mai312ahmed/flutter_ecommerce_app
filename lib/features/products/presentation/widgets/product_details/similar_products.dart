import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_card.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class SimilarProducts extends StatelessWidget {
  final String category;
  final int currentProductId;

  const SimilarProducts({
    super.key,
    required this.category,
    required this.currentProductId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GetIt.I<ProductCubit>()..loadProducts(categories: [category]),
      child: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state.status == ProductStatus.loaded &&
              state.products.isNotEmpty) {
            final similarProducts = state.products
                .where((p) => p.id != currentProductId)
                .toList();

            if (similarProducts.isEmpty) {
              return const SizedBox.shrink();
            }

            final screenWidth = MediaQuery.of(context).size.width;
            final isDesktop = ResponsiveHelper.isDesktop(context);
            final isTablet = ResponsiveHelper.isTablet(context);

            int crossAxisCount = isDesktop
                ? 4
                : isTablet
                ? 3
                : 2;
            double padding = 32; // 16 left + 16 right
            double spacing = 16 * (crossAxisCount - 1).toDouble();

            final cardWidth =
                (screenWidth - padding - spacing) / crossAxisCount;
            final cardHeight = cardWidth / 0.65;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: ResponsiveHelper.padding(horizontal: 20),
                  child: Text(
                    'product_details.similar_products'.tr(),
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(16),
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.titleMedium?.color,
                    ),
                  ),
                ),
                SizedBox(height: ResponsiveHelper.height(16)),
                SizedBox(
                  height: cardHeight, // Dynamic height
                  child: ListView.separated(
                    padding: ResponsiveHelper.padding(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: similarProducts.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(width: ResponsiveHelper.width(16)),
                    itemBuilder: (context, index) {
                      return SizedBox(
                        width: cardWidth, // Dynamic width
                        child: ProductCard(
                          product: similarProducts[index],
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              AppRouter.productDetails,
                              arguments: similarProducts[index],
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink(); // Hide if loading or error for now
        },
      ),
    );
  }
}
