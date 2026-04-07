import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductColorSelector extends StatelessWidget {
  final List<String> colors;
  final int selectedIndex;
  final ValueChanged<int> onColorSelected;

  const ProductColorSelector({
    super.key,
    required this.colors,
    required this.selectedIndex,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (colors.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'product_details.select_color'.tr(),
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(14),
            fontWeight: FontWeight.bold,
            color: Theme.of(context).textTheme.titleMedium?.color,
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(12)),
        Row(
          children: List.generate(colors.length, (index) {
            final colorName = colors[index];
            final color = _getColorFromString(colorName);
            return GestureDetector(
              onTap: () => onColorSelected(index),
              child: Container(
                margin: EdgeInsets.only(right: ResponsiveHelper.width(12)),
                padding: ResponsiveHelper.padding(all: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selectedIndex == index
                        ? Theme.of(context).primaryColor
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Container(
                  width: ResponsiveHelper.radius(30),
                  height: ResponsiveHelper.radius(30),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: ResponsiveHelper.radius(5),
                        offset: Offset(0, ResponsiveHelper.height(2)),
                      ),
                    ],
                    border: color == Colors.white
                        ? Border.all(color: Colors.grey.shade300)
                        : null,
                  ),
                  child: selectedIndex == index
                      ? Icon(
                          Icons.check,
                          color:
                              color == Colors.white ||
                                  color == Colors.yellow ||
                                  color == Colors.cyan
                              ? Colors.black
                              : Colors.white,
                          size: ResponsiveHelper.radius(16),
                        )
                      : null,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Color _getColorFromString(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'black':
        return Colors.black;
      case 'white':
        return Colors.white;
      case 'blue':
        return const Color(0xFF1E88E5);
      case 'red':
        return const Color(0xFFE53935);
      case 'green':
        return const Color(0xFF43A047);
      case 'grey':
      case 'gray':
        return Colors.grey;
      case 'navy':
        return const Color(0xFF0D47A1);
      case 'orange':
        return Colors.orange;
      case 'purple':
        return Colors.purple;
      case 'yellow':
        return Colors.yellow;
      default:
        return Colors.black;
    }
  }
}
