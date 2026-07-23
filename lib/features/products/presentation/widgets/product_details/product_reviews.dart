import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/review.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductReviews extends StatelessWidget {
  final Product product;

  const ProductReviews({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final reviews = product.reviews ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'product_details.ratings_reviews'.tr(),
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(16),
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleMedium?.color,
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),

        Container(
          padding: ResponsiveHelper.padding(all: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
            boxShadow: [
              BoxShadow(
                color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.05),
                blurRadius: ResponsiveHelper.radius(10),
                offset: Offset(0, ResponsiveHelper.height(4)),
              ),
            ],
          ),
          child: Center(
            child: Column(
              children: [
                Text(
                  product.rating.rate.toStringAsFixed(1),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(32),
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return Icon(
                      index < product.rating.rate.round()
                          ? Icons.star
                          : Icons.star_border,
                      color: colorsExtension?.ratingActive ?? Colors.amber,
                      size: ResponsiveHelper.radius(20),
                    );
                  }),
                ),
                SizedBox(height: ResponsiveHelper.height(8)),
                Text(
                  '${product.rating.count} ${'product_details.reviews'.tr()}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: ResponsiveHelper.fontSize(12),
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: ResponsiveHelper.height(24)),

        if (reviews.isEmpty)
          Center(
            child: Padding(
              padding: ResponsiveHelper.padding(vertical: 24),
              child: Text(
                'product_details.no_reviews'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: ResponsiveHelper.fontSize(14),
                ),
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: reviews.length,
            separatorBuilder: (context, index) =>
                SizedBox(height: ResponsiveHelper.height(32)),
            itemBuilder: (context, index) =>
                _buildReviewItem(context, reviews[index]),
          ),
      ],
    );
  }

  Widget _buildReviewItem(BuildContext context, Review review) {
    final colorsExtension = Theme.of(context).extension<AppColorsExtension>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: ResponsiveHelper.radius(20),
                  backgroundColor: Theme.of(
                    context,
                  ).primaryColor.withValues(alpha: 0.1),
                  child: Text(
                    review.userName.characters.first.toUpperCase(),
                    style: TextStyle(
                      color: Theme.of(context).primaryColor,
                      fontWeight: FontWeight.bold,
                      fontSize: ResponsiveHelper.fontSize(16),
                    ),
                  ),
                ),
                SizedBox(width: ResponsiveHelper.width(12)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.userName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: ResponsiveHelper.fontSize(14),
                      ),
                    ),
                    Row(
                      children: List.generate(5, (index) {
                        return Icon(
                          index < review.rating.round()
                              ? Icons.star
                              : Icons.star_border,
                          color: colorsExtension?.ratingActive ?? Colors.amber,
                          size: ResponsiveHelper.radius(14),
                        );
                      }),
                    ),
                  ],
                ),
              ],
            ),
            Text(
              DateFormat(
                'MMM d, yyyy',
                context.locale.languageCode,
              ).format(review.date),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontSize: ResponsiveHelper.fontSize(11),
              ),
            ),
          ],
        ),
        SizedBox(height: ResponsiveHelper.height(12)),
        Text(
          review.comment,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: ResponsiveHelper.fontSize(13),
          ),
        ),
      ],
    );
  }
}
