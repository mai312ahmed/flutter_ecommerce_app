import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/error_widget.dart' as custom;
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/pages/product_details_page.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_card.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_filter_bubbles.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/skeletons/product_skeleton.dart';

class ProductsViewBody extends StatelessWidget {
  const ProductsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        return NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollInfo) {
            if (scrollInfo.metrics.pixels >=
                    scrollInfo.metrics.maxScrollExtent * 0.9 &&
                !state.hasReachedMax &&
                state.status != ProductStatus.loading &&
                state.status != ProductStatus.error) {
              context.read<ProductCubit>().loadProducts(
                languageCode: context.locale.languageCode,
                isLoadMore: true,
              );
            }
            return false;
          },
          child: CustomScrollView(
            slivers: [
              if (state.headerSlivers != null) ...state.headerSlivers!,

              const SliverToBoxAdapter(child: ProductFilterBubbles()),

        if (state.status == ProductStatus.loading &&
                  state.products.isEmpty)
                const ProductGridSkeleton()
              else if (state.status == ProductStatus.error &&
                  state.products.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: custom.ErrorWidget(
                    message: (state.errorMessage == null ||
                            state.errorMessage!.isEmpty)
                        ? 'home.load_products_error'.tr()
                        : state.errorMessage!.tr(),
                    onRetry: () {
                      context.read<ProductCubit>().loadProducts(
                            languageCode: context.locale.languageCode,
                          );
                    },
                  ),
                )
              else
                SliverPadding(
                  padding: ResponsiveHelper.padding(
                    top: 8,
                    bottom: 16,
                    horizontal: 16,
                  ),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.isDesktop(context)
                          ? 4
                          : ResponsiveHelper.isTablet(context)
                          ? 3
                          : 2,
                      crossAxisSpacing: ResponsiveHelper.width(16),
                      mainAxisSpacing: ResponsiveHelper.height(16),
                      childAspectRatio: 0.65,
                    ),
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final product = state.products[index];
                      final heroTag = 'product_${product.id}_grid_$index';
                      return ProductCard(
                        product: product,
                        heroTag: heroTag,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailsPage(
                                product: product,
                                heroTag: heroTag,
                              ),
                            ),
                          );
                        },
                      );
                    }, childCount: state.products.length),
                  ),
                ),

              if (!state.hasReachedMax &&
                  state.products.isNotEmpty &&
                  state.status == ProductStatus.loading)
                SliverPadding(
                  padding: ResponsiveHelper.padding(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    top: 0,
                  ),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: ResponsiveHelper.isDesktop(context)
                          ? 4
                          : ResponsiveHelper.isTablet(context)
                          ? 3
                          : 2,
                      crossAxisSpacing: ResponsiveHelper.width(16),
                      mainAxisSpacing: ResponsiveHelper.height(16),
                      childAspectRatio: 0.65,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => const ProductSkeletonItem(),
                      childCount: ResponsiveHelper.isDesktop(context)
                          ? 4
                          : ResponsiveHelper.isTablet(context)
                          ? 3
                          : 2,
                    ),
                  ),
                ),

              if (!state.hasReachedMax &&
                  state.products.isNotEmpty &&
                  state.status == ProductStatus.error)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: ResponsiveHelper.padding(all: 16),
                    child: Center(
                      child: Column(
                        children: [
                          Text(
                            (state.errorMessage == null ||
                                    state.errorMessage!.isEmpty)
                                ? 'home.load_more_error'.tr()
                                : state.errorMessage!.tr(),
                            style: const TextStyle(color: Colors.red),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              context.read<ProductCubit>().loadProducts(
                                    languageCode: context.locale.languageCode,
                                    isLoadMore: true,
                                  );
                            },
                            icon: const Icon(Icons.refresh),
                            label: Text('common.retry'.tr()),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              SliverToBoxAdapter(
                child: SizedBox(height: ResponsiveHelper.height(105)),
              ),
            ],
          ),
        );
      },
    );
  }
}
