import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'subcategory_card.dart';

class CategoriesMainContent extends StatelessWidget {
  final List subcategories;
  final String parentCategoryName;

  const CategoriesMainContent({
    super.key,
    required this.subcategories,
    required this.parentCategoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        padding: const EdgeInsets.all(16),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return FadeTransition(opacity: animation, child: child);
          },
          child: GridView.builder(
            key: ValueKey<String>(parentCategoryName),
            padding: ResponsiveHelper.padding(
              all: 12,
            ).copyWith(bottom: ResponsiveHelper.height(100)),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 180,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemCount: subcategories.length,
            itemBuilder: (context, index) {
              final subcategory = subcategories[index];
              return SubcategoryCard(
                subcategory: subcategory,
                index: index,
                parentCategoryName: parentCategoryName,
                subcategories: subcategories,
              );
            },
          ),
        ),
      ),
    );
  }
}
