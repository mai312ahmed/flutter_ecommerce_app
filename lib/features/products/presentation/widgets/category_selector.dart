import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class CategorySelector extends StatelessWidget {
  final List<dynamic> categories;
  final Set<int> selectedIndices;
  final Function(int, bool) onCategoryToggle;

  const CategorySelector({
    super.key,
    required this.categories,
    required this.selectedIndices,
    required this.onCategoryToggle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Container(
      height: ResponsiveHelper.height(60),
      padding: ResponsiveHelper.padding(vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: (colorsExtension?.shadow ?? Colors.black)
                .withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.separated(
        padding: ResponsiveHelper.padding(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) =>
            SizedBox(width: ResponsiveHelper.width(12)),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedIndices.contains(index);
          final String name = category['name'] as String;

          return FilterChip(
            showCheckmark: false,
            selected: isSelected,
            label: Text(name.tr()),
            labelStyle: TextStyle(
              color: isSelected
                  ? theme.colorScheme.onPrimary
                  : Theme.of(context).textTheme.bodyLarge?.color,
              fontSize: ResponsiveHelper.fontSize(13),
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
            backgroundColor: Theme.of(context).cardColor,
            selectedColor: Theme.of(context).primaryColor,
            elevation: 0,
            pressElevation: 2,
            padding: ResponsiveHelper.padding(horizontal: 4, vertical: 0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
              side: BorderSide(
                color: isSelected ? Colors.transparent : theme.dividerColor,
                width: 1,
              ),
            ),
            onSelected: (selected) => onCategoryToggle(index, selected),
          );
        },
      ),
    );
  }
}
