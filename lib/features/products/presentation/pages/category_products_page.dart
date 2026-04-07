import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import '../cubit/category_products_cubit.dart';
import '../widgets/category_products_body.dart';

class CategoryProductsPage extends StatelessWidget {
  final String parentCategoryName;
  final List<dynamic> subcategories;
  final int initialSubcategoryIndex;

  const CategoryProductsPage({
    super.key,
    required this.parentCategoryName,
    required this.subcategories,
    required this.initialSubcategoryIndex,
  });

  @override
  Widget build(BuildContext context) {
    final languageCode = context.locale.languageCode;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            final List<String> initialFilters = initialSubcategoryIndex == -1
                ? [parentCategoryName]
                : [subcategories[initialSubcategoryIndex]['name'] as String];

            return sl<ProductCubit>()..loadProducts(
              categories: initialFilters,
              languageCode: languageCode,
            );
          },
        ),
        BlocProvider(
          create: (context) =>
              CategoryProductsCubit(initialIndex: initialSubcategoryIndex),
        ),
      ],
      child: Scaffold(
        appBar: CustomAppBar(title: parentCategoryName.tr(), centerTitle: true),
        body: CategoryProductsBody(
          parentCategoryName: parentCategoryName,
          subcategories: subcategories,
        ),
      ),
    );
  }
}
