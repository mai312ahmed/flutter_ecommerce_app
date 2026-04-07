import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/category_products_cubit.dart';
import '../cubit/product_cubit.dart';
import 'category_selector.dart';
import 'products_paginated_grid.dart';

class CategoryProductsBody extends StatelessWidget {
  final String parentCategoryName;
  final List<dynamic> subcategories;

  const CategoryProductsBody({
    super.key,
    required this.parentCategoryName,
    required this.subcategories,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<CategoryProductsCubit, CategoryProductsState>(
          builder: (context, state) {
            return CategorySelector(
              categories: subcategories,
              selectedIndices: state.selectedIndices,
              onCategoryToggle: (index, selected) {
                context.read<CategoryProductsCubit>().toggleCategory(
                  index,
                  selected,
                );

                final newIndices = Set<int>.from(state.selectedIndices);
                if (selected) {
                  newIndices.add(index);
                } else {
                  newIndices.remove(index);
                }

                final List<String> filterCategories =
                    newIndices.isEmpty
                        ? [parentCategoryName]
                        : newIndices
                            .map((i) => subcategories[i]['name'] as String)
                            .toList();

                context.read<ProductCubit>().loadProducts(
                  categories: filterCategories,
                  languageCode: context.locale.languageCode,
                );
              },
            );
          },
        ),
        const Expanded(
          child: ProductsPaginatedGrid(heroTagPrefix: 'category_page'),
        ),
      ],
    );
  }
}
