import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/categories/data/static_categories.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';

class ProductFilterBubbles extends StatelessWidget {
  const ProductFilterBubbles({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        if (state.categories.isEmpty) {
          return const SizedBox.shrink();
        }

        return Builder(
          builder: (context) {
            final isDesktop = ResponsiveHelper.isDesktop(context);
            final containerHeight = isDesktop
                ? ResponsiveHelper.height(240)
                : ResponsiveHelper.height(200, min: 180, max: 240);

            const double childAspectRatio = 0.85;

            return Container(
              height: containerHeight,
              padding: ResponsiveHelper.padding(horizontal: 8),
              margin: ResponsiveHelper.padding(bottom: 8),
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                scrollDirection: Axis.horizontal,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: ResponsiveHelper.width(8),
                  crossAxisSpacing: ResponsiveHelper.height(8),
                  childAspectRatio: childAspectRatio,
                ),
                itemCount: appCategories.length,
                itemBuilder: (context, index) {
                  final category = appCategories[index];
                  final categoryKey = category['name'] as String;
                  final categoryName = categoryKey.tr();
                  final isSelected = state.selectedCategory == categoryKey;

                  return InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRouter.categoryProducts,
                        arguments: {
                          'parentCategoryName': categoryKey,
                          'subcategories': category['subcategories'],
                          'initialSubcategoryIndex': -1,
                        },
                      );
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: ResponsiveHelper.padding(
                            all: 12,
                            min: 8,
                            max: 16,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Theme.of(context).primaryColor
                                : Theme.of(context).cardColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            category['icon'] as IconData,
                            color: isSelected
                                ? Colors.white
                                : Theme.of(context).primaryColor,
                            size: ResponsiveHelper.radius(24, min: 18, max: 28),
                          ),
                        ),
                        SizedBox(height: ResponsiveHelper.height(4)),
                        Text(
                          categoryName,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: ResponsiveHelper.fontSize(
                              12,
                              min: 10,
                              max: 14,
                            ),
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSelected
                                ? Theme.of(context).primaryColor
                                : Theme.of(context).textTheme.bodyMedium?.color,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
