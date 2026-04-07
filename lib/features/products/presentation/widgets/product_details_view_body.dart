import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/product_color_selector.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/product_info_section.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/product_reviews.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/product_size_selector.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/product_specifications.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/similar_products.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_image_carousel.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/helpers/helper_method.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/product_details/product_bottom_action.dart';

class ProductDetailsViewBody extends StatefulWidget {
  final Product product;
  final String heroTag;

  const ProductDetailsViewBody({
    super.key,
    required this.product,
    required this.heroTag,
  });

  @override
  State<ProductDetailsViewBody> createState() => _ProductDetailsViewBodyState();
}

class _ProductDetailsViewBodyState extends State<ProductDetailsViewBody> {
  int _selectedColorIndex = 0;
  int _selectedSizeIndex = 0;

  List<String> _getImagesForSelectedColor() {
    final List<String> allImages = [];

    // 1. Add Color Specific Images (if any)
    if (widget.product.colors != null &&
        widget.product.colors!.isNotEmpty &&
        widget.product.colorImages != null) {
      final selectedColor = widget.product.colors![_selectedColorIndex];
      final colorSpecificImages = widget.product.colorImages![selectedColor];

      if (colorSpecificImages != null && colorSpecificImages.isNotEmpty) {
        allImages.addAll(colorSpecificImages);
      }
    }

    // 2. Add General Images (images field)
    if (widget.product.images != null && widget.product.images!.isNotEmpty) {
      allImages.addAll(widget.product.images!);
    }

    // 3. Ensure Main Image is included if still empty
    if (allImages.isEmpty) {
      allImages.add(widget.product.image);
    }

    // 4. Return unique images to avoid duplication (e.g. main image repeated)
    return allImages.toSet().toList();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductImageCarousel(
                  images: _getImagesForSelectedColor(),
                  heroTag: widget.heroTag,
                ),

                Container(
                  padding: ResponsiveHelper.padding(all: 20),
                  decoration: BoxDecoration(color: Theme.of(context).cardColor),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProductInfoSection(product: widget.product),

                      SizedBox(height: ResponsiveHelper.height(24)),

                      if (widget.product.colors != null &&
                          widget.product.colors!.isNotEmpty) ...[
                        ProductColorSelector(
                          colors: widget.product.colors!,
                          selectedIndex: _selectedColorIndex,
                          onColorSelected: (index) {
                            setState(() {
                              _selectedColorIndex = index;
                            });
                          },
                        ),
                        SizedBox(height: ResponsiveHelper.height(24)),
                      ],

                      if (widget.product.sizes != null &&
                          widget.product.sizes!.isNotEmpty) ...[
                        ProductSizeSelector(
                          sizes: widget.product.sizes!,
                          selectedIndex: _selectedSizeIndex,
                          stockPerSize: (widget.product.colorStock != null)
                              ? ((widget.product.colors != null &&
                                        widget.product.colors!.isNotEmpty)
                                    ? widget.product.colorStock![widget
                                          .product
                                          .colors![_selectedColorIndex]]
                                    : widget.product.colorStock!['default'])
                              : null,
                          onSizeSelected: (index) {
                            setState(() {
                              _selectedSizeIndex = index;
                            });
                          },
                        ),
                        SizedBox(height: ResponsiveHelper.height(24)),
                      ],

                      ProductSpecifications(product: widget.product),
                      SizedBox(height: ResponsiveHelper.height(24)),

                      Text(
                        'product_details.description'.tr(),
                        style: TextStyle(
                          fontSize: ResponsiveHelper.fontSize(16),
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).textTheme.titleMedium?.color,
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.height(8)),
                      Text(
                        widget.product.localizedDescription(
                          context.locale.languageCode,
                        ),
                        style: TextStyle(
                          fontSize: ResponsiveHelper.fontSize(13),
                          color: Theme.of(context).textTheme.bodyMedium?.color,
                          height: 1.5,
                        ),
                      ),

                      SizedBox(height: ResponsiveHelper.height(32)),

                      ProductReviews(product: widget.product),

                      SizedBox(height: ResponsiveHelper.height(32)),

                      SimilarProducts(
                        category: widget.product.category,
                        currentProductId: widget.product.id,
                      ),

                      SizedBox(height: ResponsiveHelper.height(20)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),

        ProductBottomAction(
          price: widget.product.price.toDouble(), // Ensure double
          onAddToCart: _addToCart,
        ),
      ],
    );
  }

  void _addToCart() {
    final colorName =
        (widget.product.colors != null && widget.product.colors!.isNotEmpty)
        ? widget.product.colors![_selectedColorIndex]
        : null;
    final sizeName =
        (widget.product.sizes != null && widget.product.sizes!.isNotEmpty)
        ? widget.product.sizes![_selectedSizeIndex]
        : null;

    context.read<CartCubit>().addToCart(
      widget.product,
      color: colorName,
      size: sizeName,
    );
    HelperMethod.showSnackBar(
      context,
      'products.added_to_cart',
      type: SnackBarType.success,
    );
  }
}
