import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/widgets/fade_in_widget.dart';
import '../../data/static_categories.dart';
import 'categories_sidebar.dart';
import 'categories_main_content.dart';

class CategoriesViewBody extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  const CategoriesViewBody({
    super.key,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final currentCategory = appCategories[selectedIndex];
    
    return FadeInWidget(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CategoriesSidebar(
            selectedIndex: selectedIndex,
            onCategorySelected: onCategorySelected,
          ),
          CategoriesMainContent(
            subcategories: currentCategory['subcategories'] as List,
            parentCategoryName: currentCategory['name'] as String,
          ),
        ],
      ),
    );
  }
}
