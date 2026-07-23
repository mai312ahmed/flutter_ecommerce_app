import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../data/static_categories.dart';
import 'category_sidebar_item.dart';

class CategoriesSidebar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onCategorySelected;

  const CategoriesSidebar({
    super.key,
    required this.selectedIndex,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ResponsiveHelper.width(100, min: 85, max: 130),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(
          right: Directionality.of(context) == TextDirection.ltr
              ? BorderSide(color: Theme.of(context).dividerColor, width: 1)
              : BorderSide.none,
          left: Directionality.of(context) == TextDirection.rtl
              ? BorderSide(color: Theme.of(context).dividerColor, width: 1)
              : BorderSide.none,
        ),
      ),
      child: ListView.separated(
        padding: EdgeInsets.only(bottom: ResponsiveHelper.height(100)),
        itemCount: appCategories.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, indent: 16, endIndent: 16),
        itemBuilder: (context, index) {
          return CategorySidebarItem(
            category: appCategories[index],
            isSelected: selectedIndex == index,
            onTap: () => onCategorySelected(index),
          );
        },
      ),
    );
  }
}
