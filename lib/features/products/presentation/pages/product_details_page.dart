import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details_view_body.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details_shimmer.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';

class ProductDetailsPage extends StatelessWidget {
  final Product? product;
  final int? productId;
  final String? heroTag;

  const ProductDetailsPage({
    super.key,
    this.product,
    this.productId,
    this.heroTag,
  }) : assert(
         product != null || productId != null,
         'Either product or productId must be provided',
       );

  @override
  Widget build(BuildContext context) {
    if (product != null) {
      return ProductDetailsView(product: product!, heroTag: heroTag);
    }

    return BlocProvider(
      create: (context) => sl<ProductCubit>()..loadProductById(productId!),
      child: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state.status == ProductStatus.loadingSingle) {
            return const ProductDetailsShimmer();
          }

          if (state.status == ProductStatus.error) {
            return Scaffold(
              appBar: AppBar(),
              body: Center(
                child: Padding(
                  padding: ResponsiveHelper.padding(all: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline_rounded,
                        size: ResponsiveHelper.radius(60),
                        color: Theme.of(context).colorScheme.error,
                      ),
                      SizedBox(height: ResponsiveHelper.height(16)),
                      Text(
                        state.errorMessage ?? 'common.error'.tr(),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: ResponsiveHelper.fontSize(16),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.height(20)),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<ProductCubit>().loadProductById(productId!);
                        },
                        icon: const Icon(Icons.refresh),
                        label: Text('common.retry'.tr()),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          if (state.status == ProductStatus.loaded &&
              state.products.isNotEmpty) {
            return ProductDetailsView(
              product: state.products.first,
              heroTag: heroTag,
            );
          }

          return const Scaffold(body: SizedBox.shrink());
        },
      ),
    );
  }
}

class ProductDetailsView extends StatelessWidget {
  final Product product;
  final String? heroTag;

  const ProductDetailsView({super.key, required this.product, this.heroTag});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: productDetailsAppBar(context),
      body: SafeArea(
        child: ProductDetailsViewBody(
          product: product,
          heroTag: heroTag ?? product.id.toString(),
        ),
      ),
    );
  }

  CustomAppBar productDetailsAppBar(BuildContext context) {
    return CustomAppBar(
      title: product.localizedTitle(context.locale.languageCode),
      actions: [
        IconButton(
          icon: Icon(Icons.share, size: ResponsiveHelper.radius(24)),
          onPressed: () async {
            await SharePlus.instance.share(
              ShareParams(
                text: 'product_details.share_text'.tr(
                  args: [
                    product.localizedTitle(context.locale.languageCode),
                    product.localizedDescription(context.locale.languageCode),
                    product.price.toString(),
                    "common.currency".tr(),
                  ],
                ),
                subject: 'product_details.share_subject'.tr(),
              ),
            );
          },
        ),
        BlocBuilder<WishlistCubit, WishlistState>(
          builder: (context, state) {
            final isWishlisted = context
                .read<WishlistCubit>()
                .isProductWishlisted(product.id);
            return IconButton(
              icon: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: isWishlisted ? Colors.red : null,
                size: ResponsiveHelper.radius(24),
              ),
              onPressed: () {
                context.read<WishlistCubit>().toggleWishlist(product);
              },
            );
          },
        ),
      ],
    );
  }
}
