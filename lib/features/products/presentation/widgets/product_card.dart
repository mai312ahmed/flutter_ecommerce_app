import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/fade_in_widget.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final String? heroTag;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return FadeInWidget(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(15)),
            boxShadow: [
              BoxShadow(
                color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
                spreadRadius: 1,
                blurRadius: ResponsiveHelper.radius(5),
                offset: Offset(0, ResponsiveHelper.height(3)),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Hero(
                      tag: heroTag ?? product.id,
                      child: ClipRRect(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(ResponsiveHelper.radius(15)),
                        ),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          color: Theme.of(context).colorScheme.surface,
                          child: CachedNetworkImage(
                            imageUrl: product.image,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            placeholder: (context, url) =>
                                const CustomShimmer.rectangular(
                                  height: double.infinity,
                                ),
                            errorWidget: (context, url, error) =>
                                const Center(child: Icon(Icons.error_outline)),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: ResponsiveHelper.height(8),
                      right: ResponsiveHelper.width(8),
                      child: BlocBuilder<WishlistCubit, WishlistState>(
                        builder: (context, state) {
                          final isWishlisted = context
                              .read<WishlistCubit>()
                              .isProductWishlisted(product.id);
                          return GestureDetector(
                            onTap: () {
                              context.read<WishlistCubit>().toggleWishlist(
                                product,
                              );
                            },
                            child: Container(
                              padding: ResponsiveHelper.padding(all: 4),
                              decoration: BoxDecoration(
                                color: Theme.of(context).cardColor,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: (colorsExtension?.shadow ?? Colors.black)
                                        .withValues(alpha: 0.1),
                                    blurRadius: ResponsiveHelper.radius(4),
                                    offset: Offset(
                                      0,
                                      ResponsiveHelper.height(2),
                                    ),
                                  ),
                                ],
                              ),
                              child: Icon(
                                isWishlisted
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                size: ResponsiveHelper.radius(18),
                                color: isWishlisted
                                    ? theme.colorScheme.error
                                    : theme.iconTheme.color,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: ResponsiveHelper.padding(all: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.category.tr().toUpperCase(),
                      style: TextStyle(
                        fontSize: ResponsiveHelper.fontSize(
                          10,
                          min: 8,
                          max: 12,
                        ),
                        color: Theme.of(context).textTheme.bodySmall?.color,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ResponsiveHelper.height(2)),
                    Text(
                      product.localizedTitle(context.locale.languageCode),
                      style: TextStyle(
                        fontSize: ResponsiveHelper.fontSize(
                          12,
                          min: 10,
                          max: 14,
                        ),
                        fontWeight: FontWeight.w600,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: ResponsiveHelper.height(4)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            '${"common.currency".tr()} ${product.price}',
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(
                                16,
                                min: 14,
                                max: 18,
                              ),
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).primaryColor,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: ResponsiveHelper.radius(16),
                              color: colorsExtension?.ratingActive ?? Colors.amber,
                            ),
                            SizedBox(width: ResponsiveHelper.width(2)),
                            Text(
                              product.rating.rate.toStringAsFixed(1),
                              style: TextStyle(
                                fontSize: ResponsiveHelper.fontSize(
                                  12,
                                  min: 10,
                                  max: 14,
                                ),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
