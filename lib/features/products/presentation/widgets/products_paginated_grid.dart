import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_card.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/skeletons/product_skeleton.dart';
import 'product_error_state.dart';
import 'product_empty_state.dart';

class ProductsPaginatedGrid extends StatelessWidget {
  final String? heroTagPrefix;

  const ProductsPaginatedGrid({super.key, this.heroTagPrefix = 'grid'});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state.status == ProductStatus.loading && state.products.isEmpty) {
          return const CustomScrollView(slivers: [ProductGridSkeleton()]);
        }

        if (state.status == ProductStatus.error && state.products.isEmpty) {
          return ProductErrorState(
            message: state.errorMessage ?? 'errors.general_error'.tr(),
          );
        }

        if (state.products.isEmpty) {
          return const ProductEmptyState();
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollInfo) {
            if (scrollInfo.metrics.pixels >=
                    scrollInfo.metrics.maxScrollExtent * 0.9 &&
                !state.hasReachedMax &&
                state.status != ProductStatus.loading) {
              context.read<ProductCubit>().loadProducts(
                languageCode: context.locale.languageCode,
                isLoadMore: true,
              );
            }
            return false;
          },
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding: ResponsiveHelper.padding(all: 16),
                sliver: SliverGrid(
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
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final product = state.products[index];
                    return ProductCard(
                      product: product,
                      heroTag: '${heroTagPrefix}_${product.id}_$index',
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          AppRouter.productDetails,
                          arguments: product,
                        );
                      },
                    );
                  }, childCount: state.products.length),
                ),
              ),
              if (state.status == ProductStatus.loading)
                const SliverPadding(
                  padding: EdgeInsets.only(bottom: 16),
                  sliver: SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  ),
                ),
              SliverToBoxAdapter(
                child: SizedBox(height: ResponsiveHelper.height(20)),
              ),
            ],
          ),
        );
      },
    );
  }
}
